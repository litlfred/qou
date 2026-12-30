import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:vacuum-ring",
  title: "The vacuum ring of a preadditive monoidal category",
  tags: ["category-theory", "monoidal", "pre-transcription", "vacuum-ring"],
  lean: {
    ref: "qou:QOU.BraidKnotOctonion.VacuumRingModule.vacuum_ring_every_item",
    validation: "not_checked",
  },
  uses: ["prop:vacuum-monoid", "meqou-annexes:rem:glossary-vacuum-monoid"],
  proofs: ["prf:vacuum-ring"],
  cites: ["egno2015"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.BraidKnotOctonion.VacuumRingModule.vacuum_ring_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21263." },
  ],
});
