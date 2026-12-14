// Keep the original cards, forms and server ordering intact.
(() => {
    const list = document.querySelector('[data-cm-results]');
    if (!list) return;
    const cards = Array.from(list.children).filter(el => el.matches('article.card'));
    const size = 6;
    if (cards.length <= size) return;

    const pages = Math.ceil(cards.length / size);
    const nav = document.createElement('nav');
    nav.className = 'cm-pager';
    nav.setAttribute('aria-label', '검색 결과 페이지');
    list.after(nav);

    function button(label, target, current) {
        const item = document.createElement('button');
        item.type = 'button';
        item.textContent = label;
        if (current) item.setAttribute('aria-current', 'page');
        item.disabled = target < 0 || target > pages;
        item.addEventListener('click', () => {
            render(target);
            list.focus({preventScroll: true});
            list.scrollIntoView({block: 'start'});
        });
        nav.append(item);
    }

    function render(page) {
        const all = page === 0;
        cards.forEach((card, i) => {
            card.hidden = !all && Math.floor(i / size) !== page - 1;
        });
        list.setAttribute('aria-label', all ? '전체 결과' : pages + '페이지 중 ' + page + '페이지');
        nav.replaceChildren();
        if (all) {
            button('페이지로 보기', 1);
            return;
        }
        button('이전', page === 1 ? -1 : page - 1);
        const first = Math.max(1, Math.min(page - 1, pages - 2));
        for (let n = first; n <= Math.min(first + 2, pages); n++) {
            button(String(n), n, n === page);
        }
        button('다음', page + 1);
        button('전체 보기', 0);
    }
    render(1);
})();
