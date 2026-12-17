<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ja">
<head>
	<link rel="icon" type="image/png"
    href="${pageContext.request.contextPath}/images/favicon.png">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="牛タン専門店 牛たん杜の店舗紹介。営業時間、定休日、アクセスをご案内します。">
    <title>牛たん杜 | 店舗紹介</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/about.css">
    <script src="${pageContext.request.contextPath}/js/search.js" defer></script>
</head>
<body>
    <header class="site-header">
		<a class="site-logo" href="${pageContext.request.contextPath}/index.jsp">
    		<img src="${pageContext.request.contextPath}/images/logo.png" alt="牛たん杜">
		</a>
        <nav class="site-nav" aria-label="メインナビゲーション">
            <a href="${pageContext.request.contextPath}/index.jsp">ホーム</a>
            <a href="${pageContext.request.contextPath}/about.jsp" aria-current="page">店舗紹介</a>
            <a href="${pageContext.request.contextPath}/menu.jsp">メニュー</a>
            <a href="${pageContext.request.contextPath}/shop.jsp">通販</a>
        </nav>
    </header>

    <main>
        <section class="page-hero" aria-labelledby="page-title">
            <p class="hero-label">ABOUT US</p>
            <h1 id="page-title">店舗紹介</h1>
            <p>仙台名物の牛タンを、気軽に楽しめるお店です。</p>
        </section>

        <section class="search-section" aria-labelledby="search-title">
            <h2 id="search-title">AIでお店の情報を検索</h2>
            <p>気になることを入力すると、AIが内容に合ったページへご案内します。</p>
            <form class="search-form" action="${pageContext.request.contextPath}/search" method="post" accept-charset="UTF-8">
                <label for="query">お問い合わせ内容</label>
                <div class="search-input-group">
                    <input type="text" id="query" name="query"
                           placeholder="例：牛タン定食には何が付きますか？"
                           aria-describedby="search-examples search-error">
                    <button type="submit">検索する</button>
                </div>
                <p id="search-error" class="search-error" role="alert">${requestScope.searchError}</p>
            </form>
            <p id="search-examples" class="search-examples">検索例：定休日はいつ？ ／ 単品メニューは？ ／ 通販で購入したい</p>
        </section>

        <div class="mori-about">
            <nav class="mori-about__nav" aria-label="店舗紹介のページ内リンク">
                <p>ご来店の前に</p>
                <a href="#about-hours">営業時間 <span aria-hidden="true">↓</span></a>
                <a href="#about-holiday">定休日 <span aria-hidden="true">↓</span></a>
                <a href="#about-access">アクセス <span aria-hidden="true">↓</span></a>
            </nav>

            <section class="mori-about__intro" aria-labelledby="about-title">
                <figure class="mori-about__visual">
                    <img src="${pageContext.request.contextPath}/images/mori-about-interior.png"
                         alt="木のカウンターとテーブル、弁柄色の暖簾を配した店内のイメージ"
                         width="1448" height="1086" decoding="async">
                    <figcaption>店内のイメージ（AI生成・架空店舗）</figcaption>
                </figure>
                <div class="mori-about__intro-copy">
                    <p class="mori-about__eyebrow">牛たん杜について</p>
                    <h2 id="about-title">仙台の味を、<br>心地よいひとときと。</h2>
                    <p class="mori-about__lead">牛たん杜は、仙台の食文化である牛タンを楽しんでいただくための牛タン専門店です。</p>
                    <p class="mori-about__lead">香ばしく焼き上げた牛タンを中心に、麦飯やテールスープを組み合わせた定食、単品料理などをご用意しています。</p>
                    <a class="mori-about__link" href="${pageContext.request.contextPath}/menu.jsp">メニューを見る <span aria-hidden="true">→</span></a>
                </div>
            </section>

            <section class="mori-about__section" aria-labelledby="about-care-title">
                <div class="mori-about__heading">
                    <h2 id="about-care-title">牛たん杜のこだわり</h2>
                    <p>一膳に、仙台の味わい。</p>
                </div>
                <div class="mori-about__stories">
                    <article class="mori-about__story">
                        <span class="mori-about__number" aria-hidden="true">一</span>
                        <div><h3>香ばしく焼き上げる、牛タン。</h3>
                        <p>牛たん杜の主役は、香ばしく焼き上げた牛タン。仙台で親しまれてきた味わいを、気軽にお楽しみください。</p></div>
                    </article>
                    <article class="mori-about__story">
                        <span class="mori-about__number" aria-hidden="true">二</span>
                        <div><h3>麦飯とテールスープを添えて。</h3>
                        <p>牛タンに麦飯とテールスープを組み合わせた定食。単品料理もご用意し、お好みに合わせてお選びいただけます。</p></div>
                    </article>
                </div>
            </section>

            <%-- 課題用の架空店舗です。店舗情報は必要に応じて変更してください。 --%>
            <section class="mori-about__section" aria-labelledby="store-title">
                <div class="mori-about__heading">
                    <h2 id="store-title">店舗情報</h2>
                    <p>営業時間・定休日のご案内</p>
                </div>
                <div class="mori-about__store">
                    <figure class="mori-about__visual">
                        <img src="${pageContext.request.contextPath}/images/mori-about-exterior.png"
                             alt="木格子と弁柄色の暖簾がある店舗外観のイメージ"
                             width="1448" height="1086" loading="lazy" decoding="async">
                        <figcaption>店舗外観のイメージ（AI生成・実際の所在地を示すものではありません）</figcaption>
                    </figure>
                    <table class="mori-about__facts">
                <tbody>
                    <tr><th scope="row">店舗名</th><td>牛たん杜</td></tr>
                    <tr><th scope="row">所在地</th><td>宮城県仙台市青葉区中央（仙台駅西口周辺・架空店舗）</td></tr>
                    <tr id="about-hours" tabindex="-1"><th scope="row">営業時間</th><td>昼 11:00〜15:00（L.O. 14:30）<br>夜 17:00〜22:00（L.O. 21:30）</td></tr>
                    <tr id="about-holiday" tabindex="-1"><th scope="row">定休日</th><td>水曜日</td></tr>
                    <tr><th scope="row">アクセス</th><td>JR仙台駅西口周辺</td></tr>
                    <tr><th scope="row">お支払い</th><td>現金・クレジットカード</td></tr>
                </tbody>
            </table>
                </div>
            </section>

            <section id="about-access" class="mori-about__section mori-about__access" aria-labelledby="access-title" tabindex="-1">
                <div class="mori-about__heading">
                    <h2 id="access-title">地図・アクセス</h2>
                    <p>JR仙台駅西口周辺</p>
                </div>
            <p>JR仙台駅西口周辺の地図です。</p>
            <div class="mori-about__map">
                <iframe
                    title="JR仙台駅西口周辺の地図"
                    src="https://maps.google.com/maps?q=JR%20%E4%BB%99%E5%8F%B0%E9%A7%85%20%E8%A5%BF%E5%8F%A3&amp;z=16&amp;output=embed"
                    width="100%" height="360" loading="lazy"
                    referrerpolicy="no-referrer-when-downgrade" allowfullscreen>
                </iframe>
            </div>
            <p><a href="https://www.google.com/maps/search/?api=1&amp;query=JR%20%E4%BB%99%E5%8F%B0%E9%A7%85%20%E8%A5%BF%E5%8F%A3" target="_blank" rel="noopener noreferrer">Google マップで周辺地図を開く（別タブ）</a></p>
            <p class="mori-about__note">※本サイトは授業課題用の架空店舗です。掲載している店舗情報はサンプルであり、地図は店舗の実在する所在地を示すものではありません。</p>
            </section>
        </div>
    </main>

    <footer class="site-footer">
        <p><small>&copy; 牛たん杜</small></p>
    </footer>
</body>
</html>
