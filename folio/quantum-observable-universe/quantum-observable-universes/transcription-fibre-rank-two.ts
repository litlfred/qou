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
  cites: ["bichon2003"],
  tags: ["fibre-functor", "unitarity", "volume-constraint"],
  authorNotes: [
    { kind: "note", date: "2026-12-08", body: "The Lean reference transcription_fibre_rank_two_statement bundles item 1 (C(n,2) = 1 ⇔ n = 2, and n = 2 under RankNaturality n s 1), item 2 (bichon_rank_two_discriminant_identities and rank_two_emergent_unitarity) and item 3 (rank_two_of_clebschGordan with eq_succ_of_two, from the Clebsch–Gordan rule and polynomial growth). Item 3 of the statement now names the Clebsch–Gordan rule as its hypothesis, as the Lean does." },
    {
      kind: "status",
      date: "2026-12-08",
      body: "Item 1 is conditional on the base-change hypothesis of conj:fibre-rank-naturality; the Lean `classical_limit_forces_rank_two` proves the arithmetic step $\\binom n2 = 1 \\iff n = 2$. Item 2 is proved in `rank_two_and_emergent_unitarity` over any ordered field, sorry-free, with no square roots. Item 3 derives rank two from named choice N46 (conj:fibre-polynomial-growth); Lean `QOU.BraidsAndKnots.FibreRankGrowth.polyBounded_iff_eq_two` and `eq_succ_of_two`, sorry-free.",
    },
  ],
});
