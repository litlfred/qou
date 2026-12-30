import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:obstruction-class-forces-complex-type",
  title: "A non-trivial obstruction class forbids self-duality",
  lean: {
    ref: "qou:QOU.Eightfold.obstruction_class_every_item",
  },
  uses: ["prop:knot-holonomy-self-dual-routes"],
  tags: ["eightfold-way", "flavour", "knot", "obstruction", "complex-type"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Eightfold.obstruction_class_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21223." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb group 11). Covers ObstructionClassForcesComplexType (statement), ObstructionH2 (proof), ObstructionH2Mathlib and SubgroupExtensionObstruction (scope remarks). ObstructionArithmeticCore is a helper (Fin 3 arithmetic duplicated by eq_zero_of_eq_neg_zmod_three) and gets no block. Sorry-free." },
  ],
});
