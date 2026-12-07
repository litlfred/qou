import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:fibre-polynomial-growth",
  title: "Polynomial growth of the fibre (named choice N46)",
  lean: { ref: "qou:QOU.BraidsAndKnots.FibreRankGrowth.polyBounded_iff_eq_two" },
  uses: ["def:quantum-observable-universe", "conj:fibre-rank-naturality"],
  cites: ["bichon2003", "walton-wang2016", "chirvasitu-walton-wang2019"],
  tags: ["fibre-functor", "growth", "named-choice", "conditional"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body: "**Named choice N46, adopted, not derived** (owner card answer 17:12Z 2026-12-07, thread 'Narrow the rank-two derivation gap', verbatim \"A: Growth (G) named choice, PR\" on \"Which hypothesis should carry rank two, now that the axioms provably can't?\"). It carries rank two in place of conj:fibre-rank-naturality. The axioms do not force the rank (Bichon fibre functors of every rank n ≥ 2 satisfy them). Lean: QOU/BraidsAndKnots/FibreRankGrowth.lean, sorry-free, axioms propext/Classical.choice/Quot.sound, over ℤ and ℕ, no q and no real numbers. The step from the Clebsch–Gordan rule to the rank recurrence is proved for any isomorphism-invariant, additive, multiplicative rank with rank one on the unit (fibreRanks_of_clebschGordan, rank_two_of_clebschGordan); that a fibre functor gives such a rank is the standard rank of free modules over a nonzero commutative ring, not formalised. N46 implies rank-naturality (rankNaturality_of_polyBounded). Record: docs/audits/2026-12-07-rank-two-gap-growth-route.md.",
    },
  ],
});
