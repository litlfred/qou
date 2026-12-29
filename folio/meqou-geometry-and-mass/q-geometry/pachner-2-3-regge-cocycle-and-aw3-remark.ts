import { remark } from "../../schema/builders";

export default remark({
  label: "rem:pachner-2-3-regge-cocycle-and-aw3-remark",
  interprets: "thm:spacetime-aw3-unimodular-td-pachner",
  title:
    "Shaped versus curved $q$-cell $2 \\leftrightarrow 3$ Pachner Regge remainders and the Rogers pentagon cocycle at $q_0$",
  uses: [
    "thm:spacetime-aw3-unimodular-td-pachner",
    "prop:q-cell-fcc-deficit-closed-form",
    "prop:huygens-q-geodesic-caustic-and-belt-folding",
  ],
  cites: [
    "kashaev-luo-vartanov2016",
    "pachner1991",
    "regge1961",
    "baseilhac-tsujimoto-vinet-zhedanov2019",
    "takemura2018",
  ],
  tags: [
    "pachner-moves",
    "regge-calculus",
    "shaped-triangulations",
    "rogers-dilogarithm",
    "q-tetrahedron",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-09",
      body:
        "Notes et remarques commentary on `thm:spacetime-aw3-unimodular-td-pachner` Item 4 (`open:pachner-2-3-holonomy`), backed at 85 dps by `computations/spacetime/pachner-2-3-regge-cocycle.witness.json` (`qou-w4s4`). Separates exact dihedral/Regge invariance on Kashaev-Luo-Vartanov shaped triangulations from the O(h^2) curved equilateral q_0-cell remainder (`delta_FCC(q_0) = 0.01522382 rad = 0.872261 deg`, `ell * delta_FCC = 3.17693e-3`) and records the remaining curved non-abelian crossed-module coherence boundary.",
    },
  ],
});
