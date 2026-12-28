import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:mass-of-a-closed-braid",
  title: "The mass of a closed braid is its quantum trace",
  tags: ["mass", "braid", "hecke-algebra", "markov-trace", "quantum-trace", "ring-level", "pre-transcription"],
  cites: [],
  lean: {
    ref: "qou:QOU.PreTranscription.T3BraidMassTrace.mass_of_closed_braid",
    validation: "not_checked",
  },
  uses: ["thm:mass-is-closed-trace", "thm:braid-closure-quantum-trace", "def:mass-identity"],
  proofs: ["prf:mass-of-a-closed-braid"],
  authorNotes: [
    { kind: "note", date: "2026-12-28", body: "Bean qou-mlun. Lean: `QOU/PreTranscription/T3BraidMassTrace.lean`, over any commutative ring and for every d ≥ 1. Lean counts generators, so its m is one less than the number n of strands, and its labels start at 0. The category is that of free modules of finite rank (`QOU.FreeFin`, `QOU/PreTranscription/T3WeightedDual.lean`). The remark after the statement on compatible integrals combines `scalar_of_commute` with `pow_smul_name_comp` in prose." },
  ],
});
