/*
 * qou-sim-panel.js — a figure that can come alive.
 *
 *   <script src="simulators/lib/figure-provenance.js"></script>
 *   <script src="simulators/lib/qou-sim-panel.js"></script>
 *   <qou-sim-panel record="figures/facet-split-net-depth2.provenance.json"></qou-sim-panel>
 *
 * Shows the static figure from its provenance record with the record's
 * "Generated with: ..." line under it. "Load live panel" swaps the image for the
 * simulator itself, in an iframe at the record's exact parameters with
 * ?embed=1 (controls hidden), loaded only on request so a page of figures costs
 * nothing until a reader asks. "Open simulator" opens the full page at the same
 * parameters, where the reader can change them and export a new figure with its
 * own record.
 *
 * Attributes: record (required, URL of the .provenance.json), base (prefix for
 * paths inside the record, default: the repository root inferred from the
 * record URL), height (live panel height in px, default 520), live (present:
 * load the live panel immediately).
 *
 * The element speaks the simulator side's protocol (simulators/lib/qou-sim.js):
 * it waits for {type:"qou-sim-ready"} and its export() asks the iframe for
 * {type:"qou-sim-export"}, so a host page can save a figure from the live panel.
 */
(function () {
  if (customElements.get("qou-sim-panel")) return;
  const css = `
  :host{display:block;margin:1rem 0;font:14px/1.45 system-ui,-apple-system,"Segoe UI",sans-serif;color:inherit}
  figure{margin:0;border:1px solid #8884;border-radius:8px;padding:10px;background:transparent}
  img{display:block;max-width:100%;height:auto;margin:0 auto}
  iframe{display:block;width:100%;border:0;border-radius:6px;background:#fff}
  figcaption{margin-top:8px}
  .gw{display:block;margin-top:6px;font-size:12px;opacity:.8;overflow-wrap:anywhere}
  .bar{display:flex;flex-wrap:wrap;gap:8px;margin-top:8px}
  button,a.btn{font:inherit;font-size:13px;padding:4px 10px;border-radius:6px;border:1px solid #8886;background:transparent;color:inherit;cursor:pointer;text-decoration:none}
  .err{color:#b3261e}`;

  class QouSimPanel extends HTMLElement {
    connectedCallback() {
      if (this._root) return;
      this._root = this.attachShadow({ mode: "open" });
      this._root.innerHTML = `<style>${css}</style><figure><div class="stage">loading figure record</div><figcaption></figcaption><div class="bar"></div></figure>`;
      this.load().catch((e) => { this._root.querySelector(".stage").innerHTML = `<span class="err">${e.message}</span>`; });
    }

    async load() {
      const url = new URL(this.getAttribute("record"), location.href);
      const rec = await (await fetch(url)).json();
      const P = window.QouFigureProvenance;
      const base = this.getAttribute("base")
        ? new URL(this.getAttribute("base"), location.href)
        : new URL("..", url); // records sit in <root>/figures/
      this.rec = rec; this.base = base;
      const stage = this._root.querySelector(".stage");
      const img = document.createElement("img");
      img.src = new URL(rec.output.path, base).href;
      img.alt = rec.title || rec.id;
      stage.replaceChildren(img);
      const cap = this._root.querySelector("figcaption");
      cap.textContent = rec.title || "";
      const gw = document.createElement("span");
      gw.className = "gw";
      gw.textContent = rec.generatedWith || (P ? P.generatedWith(rec) : "");
      cap.appendChild(gw);
      const bar = this._root.querySelector(".bar");
      bar.replaceChildren();
      if (rec.generator && rec.generator.kind === "simulator") {
        const scene = P ? P.sceneUrl(rec) : rec.sceneUrl;
        const live = document.createElement("button");
        live.type = "button"; live.textContent = "Load live panel";
        live.onclick = () => this.goLive();
        const open = document.createElement("a");
        open.className = "btn"; open.textContent = "Open simulator"; open.target = "_blank"; open.rel = "noopener";
        open.href = new URL(scene, base).href;
        bar.append(live, open);
        if (this.hasAttribute("live")) this.goLive();
      }
      const src = document.createElement("a");
      src.className = "btn"; src.textContent = "Provenance record"; src.href = url.href;
      bar.append(src);
    }

    goLive() {
      const P = window.QouFigureProvenance;
      const scene = P.sceneUrl(this.rec, { embed: 1, theme: document.documentElement.dataset.theme || "light" });
      const f = document.createElement("iframe");
      f.title = `${this.rec.generator.title || "simulator"}: live panel`;
      f.loading = "lazy";
      f.style.height = (this.getAttribute("height") || 520) + "px";
      f.src = new URL(scene, this.base).href;
      this._frame = f;
      this._root.querySelector(".stage").replaceChildren(f);
      const b = this._root.querySelector(".bar button");
      if (b) { b.textContent = "Show static figure"; b.onclick = () => this.load(); }
    }

    /** Ask the live panel for its current figure: {figure, record}. */
    export(timeoutMs = 10000) {
      const f = this._frame;
      if (!f) return Promise.reject(new Error("the live panel is not loaded"));
      const id = Math.random().toString(36).slice(2);
      return new Promise((ok, no) => {
        const t = setTimeout(() => { removeEventListener("message", on); no(new Error("no answer from the live panel")); }, timeoutMs);
        const on = (e) => {
          if (e.source !== f.contentWindow || !e.data || e.data.type !== "qou-sim-figure" || e.data.id !== id) return;
          clearTimeout(t); removeEventListener("message", on);
          e.data.error ? no(new Error(e.data.error)) : ok(e.data);
        };
        addEventListener("message", on);
        f.contentWindow.postMessage({ type: "qou-sim-export", id }, "*");
      });
    }
  }
  customElements.define("qou-sim-panel", QouSimPanel);
})();
