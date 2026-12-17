<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ja">
<head>
	<link rel="icon" type="image/png"
    href="${pageContext.request.contextPath}/images/favicon.png">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="牛タン専門店 牛たん杜の公式サイト。店舗情報、メニュー、通販についてご案内します。">
    <title>牛たん杜 | トップページ</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <script src="${pageContext.request.contextPath}/js/search.js" defer></script>
</head>
<body>
    <header class="site-header">
        <a class="site-logo" href="${pageContext.request.contextPath}/index.jsp">
    		<img src="${pageContext.request.contextPath}/images/logo.png" alt="牛たん杜">
		</a>
        <nav class="site-nav" aria-label="メインナビゲーション">
            <a href="${pageContext.request.contextPath}/index.jsp" aria-current="page">ホーム</a>
            <a href="${pageContext.request.contextPath}/about.jsp">店舗紹介</a>
            <a href="${pageContext.request.contextPath}/menu.jsp">メニュー</a>
            <a href="${pageContext.request.contextPath}/shop.jsp">通販</a>
        </nav>
    </header>

    <main>
        <section class="hero" aria-labelledby="hero-title">

    		<div class="hero-slides" aria-hidden="true">
        		<img class="hero-slide" src="${pageContext.request.contextPath}/images/hero01.png" alt="">
        		<img class="hero-slide" src="${pageContext.request.contextPath}/images/hero02.png" alt="">
        		<img class="hero-slide" src="${pageContext.request.contextPath}/images/hero03.png" alt="">
    		</div>

    		<p class="hero-label">仙台名物・牛タン専門店</p>
    		<h1 id="hero-title">牛タンのおいしさを、心ゆくまで。</h1>
    		<p>お食事からお取り寄せまで、牛タンの魅力をお届けします。</p>
    		<a class="hero-link" href="${pageContext.request.contextPath}/menu.jsp">メニューを見る</a>

		</section>

        <section class="search-section" aria-labelledby="search-title">
            <h2 id="search-title">AIでお店の情報を検索</h2>
            <p>気になることを入力すると、AIが内容に合ったページへご案内します。</p>
            <form class="search-form" action="search" method="post" accept-charset="UTF-8">
                <label for="query">お問い合わせ内容</label>
                <div class="search-input-group">
                    <input type="text" id="query" name="query"
                           placeholder="例：牛タン定食はいくらですか？"
                           aria-describedby="search-examples search-error">
                    <button type="submit">検索する</button>
                </div>
                <p id="search-error" class="search-error" role="alert">${requestScope.searchError}</p>
            </form>
            <p id="search-examples" class="search-examples">検索例：営業時間を教えて ／ 定食の種類は？ ／ 牛タンを取り寄せたい</p>
        </section>

        <section class="guide-section" aria-labelledby="guide-title">
            <h2 id="guide-title">お店のご案内</h2>
            <div class="guide-grid">
                <article class="guide-card">
                    <h3>店舗紹介</h3>
                    <p>所在地、アクセス、営業時間、定休日などをご案内します。</p>
                    <a href="${pageContext.request.contextPath}/about.jsp">店舗情報を見る</a>
                </article>
                <article class="guide-card">
                    <h3>メニュー</h3>
                    <p>牛タン定食や単品料理、ドリンクをご紹介します。</p>
                    <a href="${pageContext.request.contextPath}/menu.jsp">メニューを見る</a>
                </article>
                <article class="guide-card">
                    <h3>通販</h3>
                    <p>ご自宅でも楽しめる牛タン関連商品をご紹介します。</p>
                    <a href="${pageContext.request.contextPath}/shop.jsp">通販商品を見る</a>
                </article>
            </div>
        </section>
    </main>

    <footer class="site-footer">
        <p><small>&copy; 牛たん杜</small></p>
    </footer>
</body>
</html>
