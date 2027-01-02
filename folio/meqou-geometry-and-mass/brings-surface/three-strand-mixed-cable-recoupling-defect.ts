import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:three-strand-mixed-cable-recoupling-defect",
  renamedFrom: ["prop:mixed-cable-recoupling-defect"],
  title: "Three-strand $(2,1)$ recoupling trace identity and multiplicativity defect criterion",
  lean: {
    ref: "qou:QOU.StandardModel.N18Recoupling.mixed_cable_every_item",
    validation: "leanok",
  },
  uses: ["meqou-foundations:def:aether-parameter"],
  proofs: ["prf:three-strand-mixed-cable-recoupling-defect"],
  cites: ["kirillov-reshetikhin1989", "kauffman-lins1994", "temperley-lieb1971"],
  tags: ["temperley-lieb", "recoupling", "three-strand", "multiplicativity-defect"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.StandardModel.N18Recoupling.mixed_cable_every_item (QOU/StandardModel/MixedCableEveryItem.lean); before, it named one item only. The recoupling F is now an array and the glued trace is the sum of a_i F_ij b_j F_ji. Axioms propext, Classical.choice, Quot.sound at most. Issue #21304." },
  ],
});
