import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:five-two-saddle-pair-collision",
  title: "The collision of the complex pair of deformed $5_2$ saddles, in closed form",
  tags: ["five-two", "cubic", "discriminant", "collision", "deformed-saddle"],
  lean: {
    ref: "qou:QOU.QBeta.FiveTwoDeformedSaddle.collision_every_item",
    validation: "leanok",
  },
  uses: ["prop:five-two-unit-circle-root-structure"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.QBeta.FiveTwoDeformedSaddle.collision_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21251." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): formal-check names: \"The Lean statement `collision_eq_arccos` is the uniqueness and location half; the existence half is `exists_collision` and `pairDisc_arccos_collCos` in the same development.\"" },
  ],
});
