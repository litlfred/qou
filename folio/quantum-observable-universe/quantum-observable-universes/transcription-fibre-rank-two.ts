import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:transcription-fibre-rank-two",
  title: "Fibre rank two from polynomial growth or classical specialization, and rational emergent unitarity",
  proofs: ["prf:transcription-fibre-rank-two"],
  lean: {
    ref: "qou:QOU.Core.FunctorialModels.rank_two_and_emergent_unitarity",
    validation: "leanok",
  },
  uses: [
    "def:quantum-observable-universe",
    "lem:su2-emergence-dagger-unitarity",
    "conj:fibre-polynomial-growth",
  ],
  cites: ["bichon2003"],
  tags: ["fibre-functor", "unitarity", "volume-constraint"],
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Owner card tap 22:10:21Z 2026-12-07, verbatim \"All fixes, rely on the N46 link\" on \"Apply the rank-two fixes now that Lean derives rank two from N46?\". Title names both routes to rank two. lean.ref stays QOU.Core.FunctorialModels.rank_two_and_emergent_unitarity, which covers item 2 (and the arithmetic of item 1). Item 3 is QOU.BraidsAndKnots.FibreRankGrowth.rank_two_and_ranks_of_clebschGordan (QOU/BraidsAndKnots/FibreRankGrowthDischarge.lean): the Clebsch–Gordan rule with an abstract rank datum, plus N46, gives rank V₁ = 2 and rank V_k = k + 1; non-vacuity growth_hypotheses_satisfiable. Sorry-free; #print axioms gives propext, Classical.choice, Quot.sound. Not formalised: that a fibre functor gives such a rank datum. Record: docs/audits/2026-12-07-qou-ihvf-rank-two-status.md §4, fix C4, L3." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Item 1 is Conditional: the axioms do not force the rank (Bichon fibre functors of every rank n ≥ 2 satisfy them). Item 3 derives rank two from named choice N46 (conj:fibre-polynomial-growth), owner card 2026-12-07 \"A: Growth (G) named choice, PR\"; Lean QOU.BraidsAndKnots.FibreRankGrowth.polyBounded_iff_eq_two and eq_succ_of_two, sorry-free. The 2026-12-01 note below over-states item 1 as proved outright.",
    },
    {
      kind: "status",
      date: "2026-12-01",
      body: "Upgraded 2026-12-01 (Owner Rulings A–C + Q1-A/B): both fibre rank 2 and positive-definite unitarity are now proved purely algebraically in `QOU/Core/FunctorialQOUModelsAndNaturality.lean` (`classical_limit_forces_rank_two`, `bichon_rank_two_discriminant_identities`, `rank_two_emergent_unitarity`, `rank_two_and_emergent_unitarity`; `0 sorry`, `0` Real/Complex imports, `0` square roots), retiring both the external unitarity premise on `lem:su2-emergence-dagger-unitarity` and the unformalised BDV citation.",
    },
  ],
});
