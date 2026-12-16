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
      date: "2026-12-09",
      body: "**Coend GK-dimension equivalence & categorical TL separation (`qou-ihvf`).** `QOU/BraidsAndKnots/FibreRankTwoAndE0Closure.lean` (Stage T2, 0 sorry) connects `PolyBounded d` directly to the truncated matrix-coefficient aether coend `C_{a,≤J}` (`thm:aether-as-observer-colimit`): `polyBounded_coendRank_iff_eq_two` proves `PolyBounded (coendRank d) ↔ PolyBounded d ↔ n = 2`, with exact cubic growth `6 · coendRank d J = (J+1)(J+2)(2J+3)` (`GKdim τ(A) = 3`) at `n = 2` vs `4^J ≤ coendRank d J` (`GKdim = ∞`) for `n ≥ 3`, while `axiom5a_exterior_unit_pins_convention_D_and_h3_weights` proves that the categorical Convention-D Markov parameter `z · [2]_q = q^2` and `y_{(1^3)} = 0` in `BraidKnotOctonion/FibreDimensionForcesTL.lean` follow from Axiom 5a (`dim_q Λ^2 V = 1`) alone without needing N46.",
    },
    {
      kind: "status",
      date: "2026-12-07",
      body: "**Named choice N46, adopted, not derived** (owner card answer 17:12Z 2026-12-07, thread 'Narrow the rank-two derivation gap', verbatim \"A: Growth (G) named choice, PR\" on \"Which hypothesis should carry rank two, now that the axioms provably can't?\"). It carries rank two in place of conj:fibre-rank-naturality. The axioms do not force the rank (Bichon fibre functors of every rank n ≥ 2 satisfy them). Lean: QOU/BraidsAndKnots/FibreRankGrowth.lean, sorry-free, axioms propext/Classical.choice/Quot.sound, over ℤ and ℕ, no q and no real numbers. The step from the Clebsch–Gordan rule to the rank recurrence is proved for any isomorphism-invariant, additive, multiplicative rank with rank one on the unit (fibreRanks_of_clebschGordan, rank_two_of_clebschGordan); that a fibre functor gives such a rank is the standard rank of free modules over a nonzero commutative ring, not formalised. N46 implies rank-naturality (rankNaturality_of_polyBounded). Record: docs/audits/2026-12-07-rank-two-gap-growth-route.md.",
    },
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «; the Lean proof covers that step.»" },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): \"Given N46 the fibre has rank two ([rank two](#prop:transcription-fibre-rank-two)).\" (forward link; prop:transcription-fibre-rank-two item 3 states rank two from polynomial growth.)" },
  ],
});
