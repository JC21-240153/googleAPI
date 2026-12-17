<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ja">
<head>
	<link rel="icon" type="image/png"
    href="${pageContext.request.contextPath}/images/favicon.png">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="牛タン専門店 牛たん杜のお食事メニュー。牛タン定食、単品料理、ドリンクをご紹介します。">
    <title>牛たん杜 | メニュー</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/menu.css">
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
            <a href="${pageContext.request.contextPath}/menu.jsp" aria-current="page">メニュー</a>
            <a href="${pageContext.request.contextPath}/shop.jsp">通販</a>
        </nav>
    </header>

    <main>
        <section class="page-hero" aria-labelledby="page-title">
            <p class="hero-label">MENU</p>
            <h1 id="page-title">お食事メニュー</h1>
            <p>香ばしく焼き上げた牛タンを、定食や単品料理でお楽しみください。</p>
        </section>

        <section class="search-section" aria-labelledby="search-title">
            <h2 id="search-title">AIでお店の情報を検索</h2>
            <p>気になることを入力すると、AIが内容に合ったページへご案内します。</p>
            <form class="search-form" action="${pageContext.request.contextPath}/search" method="post" accept-charset="UTF-8">
                <label for="query">お問い合わせ内容</label>
                <div class="search-input-group">
                    <input type="text" id="query" name="query"
                           placeholder="例：夜は何時まで営業していますか？"
                           aria-describedby="search-examples search-error">
                    <button type="submit">検索する</button>
                </div>
                <p id="search-error" class="search-error" role="alert">${requestScope.searchError}</p>
            </form>
            <p id="search-examples" class="search-examples">検索例：定食の値段は？ ／ 営業時間を教えて ／ 牛タンを取り寄せたい</p>
        </section>

        <div class="bill">
            <nav class="bill-index" id="menu-index" aria-label="メニューの種類" tabindex="-1">
                <a href="#set-meals">定食</a>
                <a href="#a-la-carte">単品料理</a>
                <a href="#drinks">ドリンク</a>
            </nav>

            <section class="bill-sets" id="set-meals" aria-labelledby="set-title" tabindex="-1">
                <div class="bill-intro">
                    <div class="bill-heading">
                        <h2 id="set-title">牛タン定食</h2>
                        <span>価格はすべて税込</span>
                    </div>
                    <p>麦飯・テールスープ・お新香付き</p>
                </div>
                <figure>
                    <img src="${pageContext.request.contextPath}/images/gyutan-teishoku.webp"
                         width="1448" height="1086" alt="香ばしく焼いた牛タンにお新香を添え、麦飯とテールスープを合わせた一膳">
                    <figcaption>写真はイメージです。</figcaption>
                </figure>
                <div class="bill-choices">
                    <article>
                        <h3>牛タン定食（塩味）</h3>
                        <p>香ばしく焼いた牛タンの旨みを、シンプルに塩で。</p>
                        <dl>
                            <div><dt>3枚6切</dt><dd>2,200円</dd></div>
                            <div><dt>4枚8切</dt><dd>2,850円</dd></div>
                        </dl>
                    </article>
                    <article>
                        <h3>味噌牛タン定食</h3>
                        <p>味噌の香りとコクで、麦飯がすすみます。</p>
                        <dl>
                            <div><dt>3枚6切</dt><dd>2,400円</dd></div>
                        </dl>
                    </article>
                    <article>
                        <h3>厚切り牛タン定食</h3>
                        <p>厚切りならではの歯ごたえと、噛むほどに広がる旨み。</p>
                        <dl>
                            <div><dt>3枚6切</dt><dd>3,300円</dd></div>
                        </dl>
                    </article>
                </div>
            </section>

            <div class="bill-lists">
                <section id="a-la-carte" aria-labelledby="single-title" tabindex="-1">
                    <h2 id="single-title">単品料理</h2>
                    <dl>
                        <div>
                            <dt>牛タン焼き（3枚6切）</dt>
                            <dd>1,800円</dd>
                            <dd class="bill-description">香ばしく焼き上げた定番の牛タン。</dd>
                        </div>
                        <div>
                            <dt>牛タンシチュー</dt>
                            <dd>1,380円</dd>
                            <dd class="bill-description">牛タンをじっくり煮込んだ、濃厚なシチュー。</dd>
                        </div>
                        <div>
                            <dt>牛タンつくね（2本）</dt>
                            <dd>650円</dd>
                            <dd class="bill-description">牛タンの食感を生かし、香ばしく焼き上げました。</dd>
                        </div>
                        <div>
                            <dt>テールスープ</dt>
                            <dd>450円</dd>
                            <dd class="bill-description">牛テールの旨みが溶け込んだスープ。</dd>
                        </div>
                    </dl>
                </section>
                <section id="drinks" aria-labelledby="drinks-title" tabindex="-1">
                    <h2 id="drinks-title">ドリンク</h2>
                    <dl>
                        <div><dt>生ビール（中）</dt><dd>650円</dd></div>
                        <div><dt>ハイボール</dt><dd>550円</dd></div>
                        <div><dt>ノンアルコールビール</dt><dd>450円</dd></div>
                        <div>
                            <dt>ソフトドリンク</dt>
                            <dd>各300円</dd>
                            <dd class="bill-description">ウーロン茶、コーラ、オレンジジュース</dd>
                        </div>
                    </dl>
                </section>
            </div>

            <div class="bill-end">
                <p>表示価格はすべて税込です。本サイトは授業課題用の架空店舗であり、商品・価格はサンプルです。</p>
                <a href="#menu-index">メニューの目次へ戻る</a>
            </div>
        </div>

        <section class="guide-section" aria-labelledby="guide-title">
            <h2 id="guide-title">ご自宅でも牛タンを</h2>
            <p>お取り寄せ用の商品は通販ページでご紹介しています。</p>
            <a href="${pageContext.request.contextPath}/shop.jsp">通販商品を見る</a>
        </section>
    </main>

    <footer class="site-footer">
        <p><small>&copy; 牛たん杜</small></p>
    </footer>
</body>
</html>
