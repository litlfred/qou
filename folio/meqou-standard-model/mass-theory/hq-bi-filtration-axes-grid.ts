import { remark } from "../../schema/builders";

export default remark({
  label: "rem:hq-bi-filtration-axes-grid",
  title: "The bi-filtration: axes, refinements, compatibility and low-degree grid",
  interprets: "meqou-geometry-and-mass:def:hq-bi-filtration",
  uses: ["meqou-geometry-and-mass:def:hq-bi-filtration", "meqou-geometry-and-mass:rem:chirality-period-pairing", "meqou-geometry-and-mass:rem:bring-embeddable-knots"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Split from def:hq-bi-filtration (bean cldt, clarity-defn-tight): the axes and refinements, the compatibility table, the low-(n, K) grid and the tooling-unification note, unchanged." },
  ],
});
