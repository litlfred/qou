/* tetra-ribbons-cards.js: the drawings of simulators/tetra_ribbons.html, one entry per figure.
 * def   the block on main that the drawing illustrates
 * words the braid words it draws (+i is sigma_{i-1} or sigma_i as the block numbers them, from the left),
 *       checked against the block's text and exactly in computations/figures/tetra_ribbons/check.mjs
 * cd    the commutative diagram; eq the equation in ribbons. */
(function (root) {
  "use strict";
  const { Tangle } = root.TetraRibbons;
  const T = (c, o) => new Tangle(c, o);
  const SUB = "₀₁₂₃₄₅₆₇₈₉";
  const sig = (g, base = 0) => `σ_{${Math.abs(g) - 1 + base}}` + (g < 0 ? "^{−1}" : "");
  const over = (n, g) => `${n}|` + (g > 0 ? `${g}>${g + 1}` : `${-g + 1}>${-g}`);
  const swap = (p, g) => { const i = Math.abs(g) - 1, q = [...p]; [q[i], q[i + 1]] = [q[i + 1], q[i]]; return q; };
  const ends = (w, p) => w.reduce(swap, p);
  /** one vertical path, an arrow for each letter */
  const path = (w, names, base = 0) => { let p = names; const r = [p.join("⊗")]; for (const g of w) { p = swap(p, g); r.push({ l: sig(g, base), g: over(names.length, g) }, p.join("⊗")); } return r; };
  const plain = (kinds, names = kinds, h = 3) => T(kinds).close(names, names, h);
  const braid = (w, kinds, names = kinds, o = {}) => { const t = T(kinds).word(w).close(names, o.top || ends(w, names), o.min || 0); if (o.U) t.U = o.U; return t; };
  const closed = (w, kinds, U) => { const t = T(kinds).word(w).closure(kinds.length); if (U) t.U = U; return t; };
  const V3 = ["V", "V", "V"];
  /** a strand from column x gives off kind c into column x2 / takes column x2 in again */
  const off = (t, x, x2, c, dy = 1) => { const y = t.cur[x].y + .6; t.run(x, y); t.band(c, Array.from({ length: 25 }, (_, k) => { const s = k / 24; return [x + (x2 - x) * s * s * (3 - 2 * s), y + dy * s]; })); t.start(x2, c, y + dy); return t.dot(x, y, t.cur[x].c); };
  const into = (t, x2, x, dy = 1) => { const a = t.cur[x2]; t.band(a.c, Array.from({ length: 25 }, (_, k) => { const s = k / 24; return [x2 + (x - x2) * s * s * (3 - 2 * s), a.y + dy * s]; })); delete t.cur[x2]; t.run(x, a.y + dy); return t.dot(x, a.y + dy, t.cur[x].c); };
  const reeb = (c) => { const t = off(T([c, null]), 0, 1, "O"); t.side(1.1, .78, "Ω", "O"); t.bead(1, "ι", { to: "A", gap: .3, c: "O" }); into(t, 1, 0); t.side(1.1, 2.82, "A", "A"); return t.close([c], [c], 3.6); };
  const gauge = (c) => { const t = T([c, null]); t.start(1, "O", .55); t.marks.push({ k: "bead", x: 1, y: .55, text: "a", c: "O" }); t.side(1.42, 1.15, "Ω", "O"); t.run(1, 1.3); t.bead(1, "ι", { to: "A", gap: .35, c: "O" }); into(t, 1, 0); t.side(1.1, 2.82, "A", "A"); return t.close([c], [c], 3.6); };
  const capOf = (c, l, r, f) => { const t = T(c); if (f) f(t); return t.cap(0, 1, 1.9).close([l, r], []); };
  const tl = (x1, x2, t) => t.cap(x1, x2).cup(x1, x2, "V", "V", t.high + 1);
  const V_ = "V^{*}";

  const C = {
    "crossing": { title: "A crossing and its inverse", def: "meqou-foundations:def:braid-group", words: [[1], [-1], [1, -1]],
      eq: () => ["σ_{1} =", braid([1], ["X", "Y"]), "σ_{1}^{−1} =", braid([-1], ["X", "Y"]), "\n", "σ_{1}σ_{1}^{−1} =", braid([1, -1], ["X", "Y"]), "=", plain(["X", "Y"], ["X", "Y"], 4.9)] },
    "braid-relation": { title: "The braid relation", def: "meqou-foundations:def:braid-group", words: [[1, 2, 1], [2, 1, 2]],
      cd: () => [path([1, 2, 1], ["X", "Y", "Z"], 1), path([2, 1, 2], ["X", "Y", "Z"], 1)],
      eq: () => [braid([1, 2, 1], ["X", "Y", "Z"]), "=", braid([2, 1, 2], ["X", "Y", "Z"])] },
    "hecke-relation": { title: "The Hecke relation", def: "meqou-foundations:prop:braiding-hecke-relation", words: [[1], [-1]],
      cd: () => [["V⊗V", { l: "T − T^{−1}" }, "V⊗V"], ["V⊗V", { l: "(q − q^{−1})·id" }, "V⊗V"]],
      eq: () => [braid([1], ["V", "v"], ["V", "V"]), "−", braid([-1], ["V", "v"], ["V", "V"]), "= (q − q^{−1})", plain(["V", "v"], ["V", "V"], 1.95)] },
    "time-of-a-pair": { title: "The turn of a pair", def: "meqou-foundations:def:quantum-universe", words: [[1, 1]],
      cd: () => [["X⊗Y", { l: "T_{X⊗Y}" }, "X⊗Y"], ["X⊗Y", { l: "T_{X}⊗T_{Y}" }, "X⊗Y", { l: "β_{X,Y}", g: "2|1>2" }, "Y⊗X", { l: "β_{Y,X}", g: "2|1>2" }, "X⊗Y"]],
      eq: () => [T(["X", "Y"]).run(0, 2).run(1, 2).box(0, 1, "T_{X⊗Y}").close(["X", "Y"], ["X", "Y"], 5), "=", (() => { const t = T(["X", "Y"]); t.turn(0).turn(1); return t.word([1, 1]).close(["X", "Y"], ["X", "Y"]); })()] },
    "snake": { title: "The snake identities", def: "meqou-foundations:def:snake-identity", words: [],
      cd: () => [["V", { l: "id⊗coev" }, `V⊗${V_}⊗V`, { l: "ev⊗id" }, "V"], ["V", { l: "id" }, "V"]],
      eq: () => { const s = (a, b, m) => { const X = (x) => (m ? 2 - x : x), t = T(m ? [null, null, a] : [a, null, null]); t.cup(Math.min(X(1), X(2)), Math.max(X(1), X(2)), "V", "V", 1.1); t.cap(Math.min(X(0), X(1)), Math.max(X(0), X(1)), 1.9); return t.side(1.45, 1.5, b).close(m ? ["", "", a === "V" ? "V" : a] : [a], m ? [a] : ["", "", a], 3); };
        const bare = (a) => T(["V"]).close([a], [a], 3);
        const L = s("V", V_), R = s("V", "V", 1); R.labels = [{ x: 1.45, y: 1.5, text: "V" }, { x: 2, y: -.34, text: V_ }, { x: 0, y: R.h + .36, text: V_ }];
        return [L, "=", bare("V"), "and", R, "=", bare(V_)]; } },
    "cap-and-cup": { title: "Cap and cup between strands", def: "meqou-foundations:prop:tl-relations-from-self-dual-strand", words: [],
      cd: () => [["V⊗V", { l: "ev" }, "∅", { l: "coev" }, "V⊗V"], ["V⊗V", { l: "e" }, "V⊗V"]],
      eq: () => { const e = () => tl(0, 1, T(["V", "V"])), e3 = T(V3); tl(0, 1, e3); tl(1, 2, e3); tl(0, 1, e3);
        const one = T(V3); tl(0, 1, one); return ["e =", e().close(["V", "V"], ["V", "V"]), "e_{1}e_{2}e_{1} =", Object.assign(e3.close(V3, V3), { U: 34 }), "=", one.close(V3, V3)]; } },
    "pairing": { title: "The Frobenius pairing is a cap", def: "meqou-foundations:def:frobenius-pairing", words: [],
      cd: () => [["A⊗A", { l: "μ" }, "A", { l: "∫_{A}" }, "∅"], ["A⊗A", { l: "∫ab" }, "∅"]],
      eq: () => [T(["A", "A"]).level(.4, 0, 1).join([0, 1], .5, "A").end(.5).close(["A", "A"], []), "=", capOf(["A", "A"], "A", "A")] },
    "time-by-parts": { title: "Stokes for the time difference", def: "meqou-foundations:prop:time-difference-by-parts", words: [],
      cd: () => [["A", { l: "T" }, "A", { l: "∫" }, "∅"], ["A", { l: "∫" }, "∅"]],
      eq: () => [T(["A"]).turn(0).end(0, .2).close(["A"], []), "−", T(["A"]).run(0, 2.1).end(0, .2).close(["A"], []), "= 0", "and", capOf(["A", "A"], "A", "A", (t) => t.turn(0)), "=", capOf(["A", "A"], "A", "A", (t) => t.turn(1))] },
    "discrete-stokes": { title: "Stokes: the difference crosses the pairing as its transpose", def: "meqou-geometry-and-mass:prop:discrete-energy-circulation", words: [],
      cd: () => [["C^{k}⊗C^{k+1}", { l: "d⊗id" }, "C^{k+1}⊗C^{k+1}", { l: "⟨ , ⟩" }, "∅"], ["C^{k}⊗C^{k+1}", { l: "id⊗d^{T}" }, "C^{k}⊗C^{k}", { l: "⟨ , ⟩" }, "∅"]],
      eq: () => [capOf(["X", "Y"], "C^{k}", "C^{k+1}", (t) => t.bead(0, "d", { gap: .8, to: "Y", c: "Y" })), "=", (() => { const t = T(["X", "Y"]); t.bead(1, "dᵀ", { gap: .8, to: "X", c: "X" }); return t.cap(0, 1, 1.9).close(["C^{k}", "C^{k+1}"], []); })()] },
    "stokes-crossings": { title: "Once round two lines is round each in turn", def: "meqou-foundations:rem:yekutieli-stokes", words: [[1, 2, 2, 1], [1, 2, 2, -1, 1, 1]],
      cd: () => [["L⊗L⊗L", { l: "round both", g: "3|1>2 3|2>3 3|2>3 3|1>2" }, "L⊗L⊗L"], ["L⊗L⊗L", { l: "round the far line", g: "3|1>2 3|2>3 3|2>3 3|2>1" }, "L⊗L⊗L", { l: "round the near line", g: "3|1>2 3|1>2" }, "L⊗L⊗L"]],
      eq: () => { const n = ["L^{m}", "L^{n}", "L^{k}"], a = braid([1, 2, 2, 1], ["L", "l", "m"], n), b = braid([1, 2, 2, -1, 1, 1], ["L", "l", "m"], n); b.shade(0, 6).U = 36; a.U = 36; return [a, "=", b]; } },
    "dirac-braiding": { title: "The Dirac operator of a crossing, and its square", def: "meqou-foundations:prop:braiding-dirac-twist-defect", words: [[1], [1, 1]],
      cd: () => [["X⊗Y", { l: "D_{β}", g: "2|1>2" }, "Y⊗X", { l: "D_{β}", g: "2|1>2" }, "X⊗Y"], ["X⊗Y", { l: "M" }, "X⊗Y"]],
      eq: () => ["D_{β} =", braid([1], ["X", "Y"]), "⊕", braid([1], ["Y", "X"]), "\n", "D_{β}^{2} =", braid([1, 1], ["X", "Y"]), "⊕", braid([1, 1], ["Y", "X"])] },
    "dirac-connection": { title: "The Dirac operator of a connection", def: "meqou-foundations:def:categorical-dirac-operator", words: [],
      cd: () => [["A", { l: "∇" }, "A⊗Ω", { l: "id⊗ι" }, "A⊗A", { l: "μ" }, "A"], ["A", { l: "P" }, "A"]],
      eq: () => ["D_{∇} = q^{−1}", T(["A"]).bead(0, "N", { gap: 1.8 }).close(["A"], ["A"], 3.6), "+ (1 − q^{−1})", reeb("A")] },
    "dirac-twisted": { title: "The twist of a connection by a one-form", def: "meqou-foundations:prop:module-connection-twist", words: [],
      cd: () => [["E", { l: "∇_{E}^{a}" }, "E⊗Ω", { l: "id⊗ι" }, "E⊗A", { l: "r" }, "E"], ["E", { l: "P(∇_{E}^{a})" }, "E"]],
      eq: () => ["P(∇_{E}^{a}) =", reeb("E"), "+", gauge("E")] },
    "strands": { title: "The strands V, W and L", def: "meqou-standard-model:def:standard-model", words: [],
      eq: () => [capOf(["L", "L"], "L^{*}", "L"), T(["V", "V"]).level(.4, 0, 1).join([0, 1], .5, "V").close(["V", "V"], [], 2.1).side(.5, 2.46, "Λ^{2}V"), T(["W", "W", "W"]).level(.4, 0, 1, 2).join([0, 1, 2], 1, "W").close(["W", "W", "W"], [], 2.1).side(1, 2.46, "Λ^{3}W")] },
    "photon": { title: "The photon", def: "meqou-standard-model:def:photon", words: [[], [1], [2], [1, -2]], U: 32,
      eq: () => ["γ =", plain(["X", "Y", "Z"], ["", "", ""], 2.95), "+ φ_{0}", braid([1], ["X", "Y", "Z"], ["", "", ""], { min: 2.95 }), "+ φ_{1}", braid([2], ["X", "Y", "Z"], ["", "", ""], { min: 2.95 }), "+ φ_{01}", braid([1, -2], ["X", "Y", "Z"], ["", "", ""])] },
    "electron": { title: "The electron", def: "meqou-standard-model:def:electron-knot", words: [[1, 2, 1]], link: [2, 1],
      cd: () => [path([1, 2, 1], V3)], eq: () => [braid([1, 2, 1], ["V", "v", "V"], V3), "closes to", closed([1, 2, 1], ["V", "v", "V"], 34)] },
    "positron": { title: "The positron, mirror picture", def: "meqou-standard-model:def:positron-knot", words: [[-1, -2, -1]], link: [2, -1],
      cd: () => [path([-1, -2, -1], [V_, V_, V_])], eq: () => [braid([-1, -2, -1], ["V", "v", "V"], [V_, V_, V_]), "closes to", closed([-1, -2, -1], ["V", "v", "V"], 34)] },
    "muon": { title: "The muon", def: "meqou-standard-model:def:muon", words: [[1, 1, 1, 1, -2]], link: [2, 2], U: 28,
      cd: () => [["V⊗V⊗V", { l: "σ_{0}^{4}", g: "3|1>2 3|1>2 3|1>2 3|1>2" }, "V⊗V⊗V", { l: "σ_{1}^{−1}", g: "3|3>2" }, "V⊗V⊗V"]], eq: () => [braid([1, 1, 1, 1, -2], ["V", "v", "v"], V3), "closes to", closed([1, 1, 1, 1, -2], ["V", "v", "v"], 25)] },
    "tau": { title: "The tau lepton", def: "meqou-standard-model:def:tau-lepton", words: [[1, 1, 1, 1, 1, 1, -2]], link: [2, 3], U: 24,
      cd: () => [["V⊗V⊗V", { l: "σ_{0}^{6}", g: "3|1>2 3|1>2 3|1>2 3|1>2 3|1>2 3|1>2" }, "V⊗V⊗V", { l: "σ_{1}^{−1}", g: "3|3>2" }, "V⊗V⊗V"]], eq: () => [braid([1, 1, 1, 1, 1, 1, -2], ["V", "v", "v"], V3), "closes to", closed([1, 1, 1, 1, 1, 1, -2], ["V", "v", "v"], 21)] },
    "neutrino": { title: "The neutrino", def: "meqou-standard-model:def:neutrino-knot", words: [[1]], link: [1, 0],
      eq: () => [T(["V"]).turn(0).close(["V"], ["V"]), "closes to", (() => { const t = T(["V"]).turn(0); return t.closure(1); })(), "the same framing:", closed([1], ["V", "V"], 34)] },
    "pion": { title: "The pion π⁺", def: "meqou-standard-model:def:pion", words: [[1, 1]], link: [2, 1],
      cd: () => [path([1, 1], ["u", "d̄"])], eq: () => [braid([1, 1], ["u", "d̄"]), "closes to", closed([1, 1], ["u", "d̄"], 34)] },
    "proton": { title: "The proton", def: "meqou-standard-model:def:categorical-proton", words: [[1, -2, 1, -2, 1, -2]], link: [3, 0], U: 36,
      cd: () => [path([1, -2, 1, -2, 1, -2], ["u", "u", "d"])], eq: () => [braid([1, -2, 1, -2, 1, -2], ["u", "u", "d"]), "closes to", closed([1, -2, 1, -2, 1, -2], ["u", "u", "d"], 32)] },
    "neutron": { title: "The neutron", def: "meqou-standard-model:def:categorical-neutron", words: [[1, -2, 1, -2, 1, -2]], link: [3, 0], U: 36,
      cd: () => [path([1, -2, 1, -2, 1, -2], ["u", "d", "d"])], eq: () => [braid([1, -2, 1, -2, 1, -2], ["u", "d", "d"]), "closes to", closed([1, -2, 1, -2, 1, -2], ["u", "d", "d"], 32)] },
    "beta-vertex": { title: "The word of beta decay", def: "meqou-standard-model:def:beta-decay-skein", words: [[1, 2, 1, 2, 1, 2, 1, 2, 1, 2], [1, 2, 1]], U: 36,
      cd: () => [["X⊗Y⊗Z", { l: "e^{−}", g: "3|1>2 3|2>3 3|1>2" }, "Z⊗Y⊗X", { l: "the other 7 letters", g: "3|2>3 3|1>2 3|2>3 3|1>2 3|2>3 3|1>2 3|2>3" }, ends([1, 2, 1, 2, 1, 2, 1, 2, 1, 2], ["X", "Y", "Z"]).join("⊗")]],
      eq: () => ["(σ_{0}σ_{1})^{5} =", braid([1, 2, 1, 2, 1, 2, 1, 2, 1, 2], ["X", "Y", "Z"], ["", "", ""]).shade(0, 3.98)] },
  };
  for (const [id, nm, def, n, l] of [["w-boson", "W boson", "w-boson", 4, 2], ["z-boson", "Z boson", "z-boson", 6, 3], ["higgs", "Higgs boson", "higgs-boson", 8, 4]]) {
    const w = Array(n).fill(1);
    C[id] = { title: `The mass word of the ${nm}`, def: `meqou-standard-model:def:${def}`, words: [w], link: [2, l], U: n === 4 ? 28 : n === 6 ? 24 : 20,
      eq: () => [`σ_{0}^{${n}} =`, braid(w, ["X", "Y"], ["", ""]), "closes to", closed(w, ["X", "Y"])] };
  }
  root.TetraRibbonCards = C;
})(typeof window === "undefined" ? globalThis : window);
