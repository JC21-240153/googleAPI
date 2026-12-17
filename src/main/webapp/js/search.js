document.querySelectorAll(".search-form").forEach((form) => {
    const input = form.querySelector('input[name="query"]');
    const button = form.querySelector('button[type="submit"]');
    if (!window.fetch || !window.AbortController) return;
    const label = document.createElement("span");
    label.className = "search-label";
    label.textContent = button.textContent;

    const pending = document.createElement("span");
    pending.className = "search-pending";
    pending.hidden = true;
    const lattice = document.createElement("span");
    lattice.className = "lattice-loader";
    lattice.setAttribute("aria-hidden", "true");
    for (let i = 0; i < 9; i++) {
        const dot = document.createElement("span");
        dot.className = "lattice-loader__dot";
        lattice.append(dot);
    }
    pending.append(lattice, "検索中");
    button.replaceChildren(label, pending);

    // ボタンが無効になっても、検索開始を読み上げられるようにする。
    const status = document.createElement("span");
    status.className = "search-status";
    status.setAttribute("role", "status");
    form.append(status);

    function setSearching(active) {
        button.disabled = active;
        // disabled にすると query が POST に含まれなくなる。
        input.readOnly = active;
        pending.hidden = !active;
        status.textContent = active ? "検索中です" : "";
    }

    const error = form.querySelector("#search-error");
    const unavailable = "検索に失敗しました。通信環境を確認して、もう一度お試しください。";
    let current = null;
    let timer;

    function reset() {
        clearTimeout(timer);
        if (current) current.abort();
        current = null;
        setSearching(false);
    }

    function showError(message) {
        reset();
        error.textContent = message;
        input.focus();
    }

    input.addEventListener("input", () => {
        error.textContent = "";
    });

    form.addEventListener("submit", (event) => {
        event.preventDefault();
        if (current) return;
        if (!input.value.trim()) {
            showError("検索したい内容を入力してください。");
            return;
        }

        error.textContent = "";
        const request = new AbortController();
        current = request;
        setSearching(true);

        // サーバーの応答や遷移先の読み込みが止まっても、再検索できるようにする。
        timer = setTimeout(() => {
            showError("検索に時間がかかっています。もう一度お試しください。");
        }, 22000);

        fetch(form.action, {
            method: "POST",
            headers: { Accept: "application/json" },
            body: new URLSearchParams(new FormData(form)),
            signal: request.signal
        }).then((response) => {
            if (!response.ok) throw new Error("Search failed");
            return response.json();
        }).then((result) => {
            if (current !== request) return;
            if (["about.jsp", "menu.jsp", "shop.jsp"].includes(result.page)) {
                // 移動先が表示されるまでローダーを維持する。
                window.location.assign(new URL(result.page, form.action).href);
            } else {
                showError(result.error || unavailable);
            }
        }).catch(() => {
            if (current === request) showError(unavailable);
        });
    });

    window.addEventListener("pagehide", reset);
    window.addEventListener("pageshow", (event) => {
        if (event.persisted || !current) reset();
    });
});
