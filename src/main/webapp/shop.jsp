<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ja">
<head>
	<link rel="icon" type="image/png"
    href="${pageContext.request.contextPath}/images/favicon.png?v=2">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="牛タン専門店 牛たん杜の通販商品。ご自宅で楽しめる牛タン関連商品をご紹介します。">
    <title>牛たん杜 | 通販</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/shop.css">
    <script src="${pageContext.request.contextPath}/js/search.js" defer></script>
</head>
<body>
    <header class="site-header">
        <a class="site-logo" href="${pageContext.request.contextPath}/index.jsp">
    		<img src="${pageContext.request.contextPath}/images/logo.png" alt="牛たん杜">
		</a>
        <nav class="site-nav" aria-label="メインナビゲーション">
            <a href="${pageContext.request.contextPath}/index.jsp">ホーム</a>
            <a href="${pageContext.request.contextPath}/about.jsp">店舗紹介</a>
            <a href="${pageContext.request.contextPath}/menu.jsp">メニュー</a>
            <a href="${pageContext.request.contextPath}/shop.jsp" aria-current="page">通販</a>
        </nav>
    </header>

    <main>
        <section class="page-hero" aria-labelledby="page-title">
            <p class="hero-label">ONLINE SHOP</p>
            <h1 id="page-title">通販・お取り寄せ</h1>
            <p>仙台名物の牛タンを、ご自宅で。お取り寄せ用の商品をご紹介します。</p>
        </section>

        <section class="search-section" aria-labelledby="search-title">
            <h2 id="search-title">AIでお店の情報を検索</h2>
            <p>気になることを入力すると、AIが内容に合ったページへご案内します。</p>
            <form class="search-form" action="${pageContext.request.contextPath}/search" method="post" accept-charset="UTF-8">
                <label for="query">お問い合わせ内容</label>
                <div class="search-input-group">
                    <input type="text" id="query" name="query"
                           placeholder="例：お店で食べられる定食はありますか？"
                           aria-describedby="search-examples search-error">
                    <button type="submit">検索する</button>
                </div>
                <p id="search-error" class="search-error" role="alert">${requestScope.searchError}</p>
            </form>
            <p id="search-examples" class="search-examples">検索例：牛タンを取り寄せたい ／ 定食の値段は？ ／ 営業時間を教えて</p>
        </section>

        <%-- 課題用のサンプル商品です。実際の注文・決済機能はありません。 --%>
        <div class="mori-shop">
            <section class="mori-shop__intro" aria-labelledby="shop-intro-title">
                <figure class="mori-shop__visual">
                    <img src="${pageContext.request.contextPath}/images/shop/gyutan-thick.png"
                         alt="香ばしく焼き上げた厚切り牛タンの盛り付け"
                         width="1448" height="1086" decoding="async">
                    <figcaption>調理・盛り付けイメージ</figcaption>
                </figure>
                <div class="mori-shop__intro-copy">
                    <p class="mori-shop__eyebrow">牛たん杜のお取り寄せ</p>
                    <h2 id="shop-intro-title">食卓で楽しむ、<br>牛たん杜の味。</h2>
                    <p class="mori-shop__lead">定番の塩味から、じっくり煮込んだシチューまで。<br>ご家庭で楽しめる6つの味をご紹介します。</p>
                    <a class="mori-shop__link" href="#products">6つの商品を見る <span aria-hidden="true">↓</span></a>
                </div>
            </section>

            <section class="mori-shop__products" id="products" tabindex="-1"
                     aria-labelledby="products-title" aria-describedby="shop-image-note">
                <div class="mori-shop__heading">
                    <h2 id="products-title">お取り寄せ商品</h2>
                    <p>全6品・税込表示</p>
                </div>
                <p class="mori-shop__summary">牛タン焼きから単品料理まで、ご家庭で楽しめる商品をご用意しています。</p>
                <p class="mori-shop__image-note" id="shop-image-note">写真はAI生成による調理・盛り付けイメージです。表示の内容量を再現したものではありません。</p>
                <div class="mori-shop__grid">
                    <article class="mori-shop__card">
                        <img class="mori-shop__image"
                             src="${pageContext.request.contextPath}/images/shop/gyutan-salt.png"
                             alt="焼き目を付けた牛タン塩味の盛り付け"
                             width="1448" height="1086" loading="lazy" decoding="async">
                        <div class="mori-shop__body">
                            <h3>牛タン塩味</h3>
                            <p class="mori-shop__amount">内容量：150g</p>
                            <p class="mori-shop__description">牛タン本来の旨味を楽しめる定番の塩味。</p>
                            <p class="mori-shop__price"><span>税込</span> 2,160<span>円</span></p>
                        </div>
                    </article>

                    <article class="mori-shop__card">
                        <img class="mori-shop__image"
                             src="${pageContext.request.contextPath}/images/shop/gyutan-thick.png"
                             alt="厚切り牛タンの厚さと焼き目が分かる盛り付け"
                             width="1448" height="1086" loading="lazy" decoding="async">
                        <div class="mori-shop__body">
                            <h3>厚切り牛タン塩味</h3>
                            <p class="mori-shop__amount">内容量：200g</p>
                            <p class="mori-shop__description">厚切りならではの食感を楽しめる一品です。</p>
                            <p class="mori-shop__price"><span>税込</span> 3,240<span>円</span></p>
                        </div>
                    </article>

                    <article class="mori-shop__card">
                        <img class="mori-shop__image"
                             src="${pageContext.request.contextPath}/images/shop/gyutan-miso.png"
                             alt="味噌だれをまとった牛タンの盛り付け"
                             width="1448" height="1086" loading="lazy" decoding="async">
                        <div class="mori-shop__body">
                            <h3>牛タン味噌味</h3>
                            <p class="mori-shop__amount">内容量：150g</p>
                            <p class="mori-shop__description">味噌の香りが食欲をそそる、ご飯によく合う牛タンです。</p>
                            <p class="mori-shop__price"><span>税込</span> 2,380<span>円</span></p>
                        </div>
                    </article>

                    <article class="mori-shop__card">
                        <img class="mori-shop__image"
                             src="${pageContext.request.contextPath}/images/shop/gyutan-stew.png"
                             alt="牛タンと野菜を煮込んだシチュー"
                             width="1448" height="1086" loading="lazy" decoding="async">
                        <div class="mori-shop__body">
                            <h3>牛タンシチュー</h3>
                            <p class="mori-shop__amount">内容量：200g</p>
                            <p class="mori-shop__description">牛タンをじっくり煮込んだ濃厚なシチューです。</p>
                            <p class="mori-shop__price"><span>税込</span> 1,080<span>円</span></p>
                        </div>
                    </article>

                    <article class="mori-shop__card">
                        <img class="mori-shop__image"
                             src="${pageContext.request.contextPath}/images/shop/gyutan-tsukune.png"
                             alt="器に並べた5本の牛タンつくね"
                             width="1448" height="1086" loading="lazy" decoding="async">
                        <div class="mori-shop__body">
                            <h3>牛タンつくね</h3>
                            <p class="mori-shop__amount">内容量：5本</p>
                            <p class="mori-shop__description">牛タンの食感を活かしたつくねです。</p>
                            <p class="mori-shop__price"><span>税込</span> 980<span>円</span></p>
                        </div>
                    </article>

                    <article class="mori-shop__card">
                        <img class="mori-shop__image"
                             src="${pageContext.request.contextPath}/images/shop/tail-soup.png"
                             alt="牛テールとねぎを添えた澄んだスープ"
                             width="1448" height="1086" loading="lazy" decoding="async">
                        <div class="mori-shop__body">
                            <h3>テールスープ</h3>
                            <p class="mori-shop__amount">内容量：250g</p>
                            <p class="mori-shop__description">牛テールの旨味を味わえるスープです。</p>
                            <p class="mori-shop__price"><span>税込</span> 540<span>円</span></p>
                        </div>
                    </article>
                </div>
                <p class="mori-shop__note">※表示価格はすべて税込です。本サイトは授業課題用の架空店舗です。商品・価格はサンプルであり、実際の注文・決済・配送は行っておりません。</p>
            </section>
        </div>

        <section class="guide-section" aria-labelledby="guide-title">
            <h2 id="guide-title">お店でも牛タンを</h2>
            <p>店内で提供している牛タン定食や単品料理は、メニューページでご紹介しています。</p>
            <a href="${pageContext.request.contextPath}/menu.jsp">お食事メニューを見る</a>
        </section>
    </main>

    <footer class="site-footer">
        <p><small>&copy; 牛たん杜</small></p>
    </footer>
</body>
</html>
