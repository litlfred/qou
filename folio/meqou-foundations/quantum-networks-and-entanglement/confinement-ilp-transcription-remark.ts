import { remark } from "../../schema/builders";

export default remark({
  label: "rem:confinement-ilp-transcription",
  title: "What the confinement ILP needs from transcription",
  interprets: "def:confinement-ilp",
  uses: ["def:confinement-ilp", "prop:confinement-ilp-cone", "prop:q-ilp-crystal-limit", "meqou-standard-model:rem:ilp-solution-count-unwrap", "meqou-standard-model:rem:photon-pair-polygon", "meqou-standard-model:rem:ilp-covalent-bond", "meqou-standard-model:rem:shell-filling-electronegativity-ilp"],
  tags: ["ilp", "confinement", "pre-transcription", "transcription-functor", "ground-state"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-18",
      body:
        "Tier split from the Braid interactions plan (2026-12-18): cone, lattice points, Y–Δ integrality, q-ILP crystal limit are pre-transcription; the Frobenius-positivity rows G(q), the Markov-trace weights and the confinement filtration J^ℓ use the transcription functor. Basis-free candidate for the level: docs/audits/2026-12-12-basis-free-confinement-level-literature-and-statement.md §4 (candidate, not adopted).",
    },
  ],
});
