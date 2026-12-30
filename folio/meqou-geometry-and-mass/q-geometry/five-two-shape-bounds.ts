import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:five-two-shape-bounds",
  title: "Rational brackets on the $5_2$ shape $y_1$, and $|y_1| > 1$",
  tags: ["five-two", "ideal-tetrahedron", "certified-bounds"],
  lean: {
    ref: "qou:QOU.Knot.FiveTwoShapeBounds.five_two_shape_every_item",
    validation: "leanok",
  },
  uses: ["prop:five-two-volume-constant"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Knot.FiveTwoShapeBounds.five_two_shape_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21254." },
  ],
});
