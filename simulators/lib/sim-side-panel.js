/*
 * sim-side-panel.js — opens a simulator beside the paper.
 *
 *   <button type="button" data-sim-open="../../simulators/torus_at_q.html?N=5"
 *           data-sim-title="Torus at q">Open the simulator</button>
 *   <script src="../../simulators/lib/sim-side-panel.js" defer></script>
 *
 * A click opens a panel on the right (the whole screen on a phone) and loads
 * the page in it then, never before. The page gets the reader's colour theme.
 * Close, Escape or a click beside the panel removes it, which also stops the
 * page. scripts/site-extras.py --figures writes the buttons.
 */
(function () {
  if (window.QouSimSidePanel) return;
  const css = `
.qou-sim-open{font:inherit;min-height:48px;padding:8px 18px;border-radius:10px;border:0;background:#1f4e9e;color:#fff;cursor:pointer}
.qou-sim-open:focus-visible,.qou-side :focus-visible{outline:3px solid #f0a03a;outline-offset:2px}
.qou-side{position:fixed;inset:0;width:100%;height:100%;max-width:none;max-height:none;margin:0;padding:0;border:0;background:#0006;display:flex;justify-content:flex-end}
.qou-side::backdrop{background:none}
.qou-side>div{display:flex;flex-direction:column;width:min(100%,max(60vw,720px));background:#fff;color:#16181c;box-shadow:0 0 24px #0008}
.qou-side[data-dark]>div{background:#12151a;color:#e6e8eb}
.qou-side header{display:flex;align-items:center;gap:8px;padding:6px 8px 6px 16px}
.qou-side strong{flex:1;min-width:0;overflow:hidden;text-overflow:ellipsis;white-space:nowrap}
.qou-side header a,.qou-side header button{font:inherit;color:inherit;background:none;border:1px solid #8888;border-radius:10px;min-height:48px;padding:0 14px;display:flex;align-items:center;text-decoration:none;cursor:pointer}
.qou-side iframe{flex:1;border:0;width:100%}`;
  let open = null;

  const isDark = () => {
    for (const el of [document.body, document.documentElement]) {
      const c = getComputedStyle(el).backgroundColor.match(/[\d.]+/g);
      if (c && (c.length < 4 || Number(c[3]) > 0)) return 0.3 * c[0] + 0.6 * c[1] + 0.1 * c[2] < 128;
    }
    return matchMedia("(prefers-color-scheme: dark)").matches;
  };

  // The paper has lines wider than a phone, and a fixed box covers that whole
  // width, so the panel follows the part of the page that is on the screen.
  const view = window.visualViewport;
  function fit() {
    if (!open || !view) return;
    const box = { left: view.offsetLeft, top: view.offsetTop, width: view.width, height: view.height };
    for (const side in box) open.panel.style[side] = `${box[side]}px`;
  }

  function close() {
    if (!open) return;
    const { panel, from, overflow } = open;
    open = null;
    panel.remove();
    document.documentElement.style.overflow = overflow;
    from.focus();
  }

  function show(from) {
    close();
    const url = new URL(from.dataset.simOpen, location.href);
    const dark = isDark();
    url.searchParams.set("theme", dark ? "dark" : "light");
    const make = (tag, props) => Object.assign(document.createElement(tag), props);
    const title = from.dataset.simTitle || "Simulator";
    // a modal dialog lies above everything on the page, the site's banner too
    const panel = make("dialog", { className: "qou-side", onclose: close });
    panel.toggleAttribute("data-dark", dark);
    panel.setAttribute("aria-label", title);
    const head = make("header", {});
    const quit = make("button", { type: "button", textContent: "Close", onclick: close });
    head.append(make("strong", { textContent: title }), make("a", { href: url.href, target: "_blank", rel: "noopener", textContent: "Own tab" }), quit);
    const body = make("div", {});
    body.append(head, make("iframe", { src: url.href, title }));
    panel.append(body);
    panel.onclick = (e) => { if (e.target === panel) close(); };
    open = { panel, from, overflow: document.documentElement.style.overflow };
    document.documentElement.style.overflow = "hidden";
    document.body.append(panel);
    panel.showModal();
    fit();
    quit.focus();
  }

  document.head.append(Object.assign(document.createElement("style"), { textContent: css }));
  document.addEventListener("click", (e) => {
    const b = e.target.closest && e.target.closest("[data-sim-open]");
    if (b) { e.preventDefault(); show(b); }
  });
  if (view) for (const type of ["resize", "scroll"]) view.addEventListener(type, fit);
  window.QouSimSidePanel = { show, close };
})();
