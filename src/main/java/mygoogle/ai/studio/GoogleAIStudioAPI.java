package mygoogle.ai.studio;

import java.io.IOException;
import java.net.InetSocketAddress;
import java.net.ProxySelector;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.time.Duration;

import com.google.gson.Gson;
import com.google.gson.JsonArray;
import com.google.gson.JsonElement;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;

public class GoogleAIStudioAPI {

    private final Gson gson = new Gson();

    // Z側のHTTPバージョン・接続タイムアウト・プロキシ設定を維持
    private static final HttpClient CLIENT = HttpClient.newBuilder()
            .version(HttpClient.Version.HTTP_2)
            .connectTimeout(Duration.ofSeconds(30))
            .proxy(ProxySelector.of(
                    new InetSocketAddress("172.17.0.2", 80)))
            .build();

    // TestGoogleなど、既存の呼び出し元との互換性を維持
    public String getAnswer(String inputText) {
        try {
            return getAnswerOrThrow(inputText);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            return "通信が中断されました。";
        } catch (IOException | RuntimeException e) {
            return "AIとの通信に失敗しました。";
        }
    }

    // SearchServletでは、失敗を回答文と区別できるよう例外を返す
    public String getAnswerOrThrow(String inputText)
            throws IOException, InterruptedException {

        ApiInformation info = new ApiInformation();

        JsonObject text = new JsonObject();
        text.addProperty("text", inputText);

        JsonArray parts = new JsonArray();
        parts.add(text);

        JsonObject content = new JsonObject();
        content.add("parts", parts);

        JsonArray contents = new JsonArray();
        contents.add(content);

        JsonObject payload = new JsonObject();
        payload.add("contents", contents);

        HttpRequest request = HttpRequest.newBuilder()
                .uri(URI.create(info.getUrl()))
                // JSの22秒の待機制限より先に、サーバー側で時間切れを扱う
                .timeout(Duration.ofSeconds(15))
                .header("Content-Type", "application/json")
                .header("x-goog-api-key", info.getApiKey())
                .POST(HttpRequest.BodyPublishers.ofString(
                        gson.toJson(payload)))
                .build();

        HttpResponse<String> response = CLIENT.send(
                request,
                HttpResponse.BodyHandlers.ofString());

        if (response.statusCode() != 200) {
            throw new IOException(
                    "Gemini HTTP " + response.statusCode());
        }

        return parseGeminiResponse(response.body());
    }

    private String parseGeminiResponse(String json) throws IOException {
        try {
            JsonObject root = JsonParser.parseString(json)
                    .getAsJsonObject();
            JsonArray candidates = root.getAsJsonArray("candidates");

            if (candidates != null && !candidates.isEmpty()) {
                JsonObject candidate = candidates.get(0)
                        .getAsJsonObject();
                JsonObject content = candidate.getAsJsonObject("content");

                if (content != null) {
                    JsonArray parts = content.getAsJsonArray("parts");

                    if (parts != null) {
                        for (JsonElement element : parts) {
                            JsonObject part = element.getAsJsonObject();

                            // 思考用のテキストは回答として使わない
                            if (part.has("thought")
                                    && part.get("thought").getAsBoolean()) {
                                continue;
                            }

                            if (part.has("text")
                                    && !part.get("text").isJsonNull()) {
                                String answer = part.get("text")
                                        .getAsString();

                                if (!answer.isBlank()) {
                                    return answer;
                                }
                            }
                        }
                    }
                }
            }
        } catch (RuntimeException e) {
            throw new IOException("Gemini response is invalid", e);
        }

        throw new IOException("Gemini returned no answer");
    }
}