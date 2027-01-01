import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:vacuum-ring",
  title: "The vacuum ring of a preadditive monoidal category",
  tags: ["category-theory", "monoidal", "pre-transcription", "vacuum-ring"],
  lean: {
    ref: "qou:QOU.PreTranscription.T2VacuumRing.vacuum_ring_and_hom_action",
    validation: "not_checked",
  },
  uses: ["prop:vacuum-monoid", "meqou-annexes:rem:glossary-vacuum-monoid"],
  proofs: ["prf:vacuum-ring"],
  cites: ["egno2015"],
});
