import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:transcription-fibre-rank-two",
  title: "Classical specialization forces fibre rank two and rational emergent unitarity",
  proofs: ["prf:transcription-fibre-rank-two"],
  lean: {
    ref: "qou:QOU.Core.FunctorialModels.transcription_fibre_rank_two_statement",
    validation: "leanok",
  },
  uses: [
    "def:quantum-observable-universe",
    "lem:su2-emergence-dagger-unitarity",
    "conj:fibre-polynomial-growth",
    "conj:fibre-rank-naturality",
  ],
  cites: ["bichon2003", "zhang1998", "stephenson-zhang1997"],
  tags: ["fibre-functor", "unitarity", "volume-constraint", "key-result"],
  authorNotes: [
    { kind: "note", date: "2026-12-08", body: "The Lean reference transcription_fibre_rank_two_statement (QOU/Core/TranscriptionFibreRankTwo.lean, ring- and ℕ-level) bundles item 1 (C(n,2) = 1 ⇔ n = 2, and n = 2 under RankNaturality n s 1) and item 3 (rank_two_of_clebschGordan with eq_succ_of_two, from the Clebsch–Gordan rule and polynomial growth). Item 2 is over an ordered field and is proved by bichon_rank_two_discriminant_identities and rank_two_emergent_unitarity in QOU.Core.FunctorialModels; it is kept out of the bundle so no field-typed theorem is added outside the analytic boundary (strangler base-ring ratchet)." },
    {
      kind: "status",
      date: "2026-12-08",
      body: "Item 1 is conditional on the base-change hypothesis of conj:fibre-rank-naturality; the Lean `classical_limit_forces_rank_two` proves the arithmetic step $\\binom n2 = 1 \\iff n = 2$. Item 2 is proved in `rank_two_and_emergent_unitarity` over any ordered field, sorry-free, with no square roots. Item 3 derives rank two from named choice N46 (conj:fibre-polynomial-growth); Lean `QOU.BraidsAndKnots.FibreRankGrowth.polyBounded_iff_eq_two` and `eq_succ_of_two`, sorry-free.",
    },
  ],
});
