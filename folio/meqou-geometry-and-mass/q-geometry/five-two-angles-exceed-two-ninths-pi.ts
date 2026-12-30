import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:five-two-angles-exceed-two-ninths-pi",
  title:
    "Every dihedral angle of the $5_2$ tetrahedron exceeds $2\\pi/9$, by a polynomial argument",
  tags: ["five-two", "ideal-tetrahedron", "dihedral-angles"],
  lean: {
    ref: "qou:QOU.Knot.FiveTwoNinthPower.angle_chain_every_item",
    validation: "leanok",
  },
  uses: ["prop:five-two-volume-constant", "lem:five-two-shape-bounds"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Knot.FiveTwoNinthPower.angle_chain_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21250." },
  ],
});
