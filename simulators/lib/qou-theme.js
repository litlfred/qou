/*
 * qou-theme.js: make a page follow the site's light/dark switch.
 *
 * Load it first in <head>, as a classic script, so the page paints in the
 * right scheme. It sets data-theme and data-fa-scheme on <html> to "light"
 * or "dark", picked in this order:
 *   1. ?theme=light|dark in the URL (the headless figure generator and the
 *      paper's embeds pin the scheme this way; nothing else changes it then);
 *   2. the site switch, stored as localStorage "fa-color-scheme";
 *   3. the operating system's prefers-color-scheme.
 * Without a pin it follows later changes: the switch flipped in another tab,
 * the OS scheme changing, or a host page sending {type: "folio-theme",
 * theme} by postMessage. Colours come from qou-ui.css, which keys on these
 * attributes. A page that draws with script-held colours listens for the
 * "qou-theme" event on window (detail: "light" | "dark") and redraws, and
 * reads QouTheme.get() at start.
 */
(function () {
  var d = document.documentElement;
  var pin = new URLSearchParams(location.search).get("theme");
  var os = window.matchMedia ? window.matchMedia("(prefers-color-scheme: dark)") : null;
  function pick() {
    if (pin === "light" || pin === "dark") return pin;
    var s = null;
    try { s = localStorage.getItem("fa-color-scheme"); } catch (e) { /* storage blocked */ }
    if (s === "light" || s === "dark") return s;
    return os && os.matches ? "dark" : "light";
  }
  function set(s) {
    if (d.getAttribute("data-theme") === s && d.getAttribute("data-fa-scheme") === s) return;
    d.setAttribute("data-theme", s);
    d.setAttribute("data-fa-scheme", s);
    try { window.dispatchEvent(new CustomEvent("qou-theme", { detail: s })); } catch (e) { /* old browser */ }
  }
  function apply() { set(pick()); }
  window.QouTheme = { get: function () { return d.getAttribute("data-theme") === "dark" ? "dark" : "light"; } };
  apply();
  if (pin === "light" || pin === "dark") return;
  window.addEventListener("storage", function (e) { if (e.key === "fa-color-scheme") apply(); });
  window.addEventListener("message", function (e) {
    var m = e.data;
    if (m && m.type === "folio-theme" && (m.theme === "light" || m.theme === "dark")) set(m.theme);
  });
  if (os && os.addEventListener) os.addEventListener("change", apply);
})();
