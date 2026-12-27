import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:integral-shuffle-character-trivial",
  title: "A shuffle group-like series with integer coefficients is trivial",
  lean: { ref: "qou:QOU.Torsion.ChenMultiplicativeIntegralBridge.integral_shuffle_character_trivial",
    validation: "not_checked",
  },
  uses: ["prop:chen-signature-group-like"],
  proofs: ["prf:integral-shuffle-character-trivial"],
  tags: ["shuffle-algebra", "divided-powers", "integrality", "chen-signature"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "New block for the Lean module QOU/LiftingDescent/ShuffleDividedPowers.lean (bean qou-wka6): sum_shuffleEval_comm, shufflePow, sum_shuffleEval_shufflePow, IsShuffleGroupLike.pow_eq, int_eq_zero_of_factorial_dvd_pow, IsShuffleGroupLike.eq_zero_of_int (bean qou-658f; owner tapped \"Style is good, do the rest\" on 2026-12-25). No sorry, no axiom." },
    { kind: "status", date: "2026-12-26", body: "Re-review fix 2026-12-26 (owner standing rule 2026-12-11 case 3): the closing sentence on Lie-series denominators moved to rem:integral-shuffle-lie-denominators. The proof of part 3 now follows the Lean (a prime p > |n|)." },
    { kind: "status", date: "2026-12-26", body: "Re-review round 2 fix 2026-12-26 (agreement fail, fix22-review-v1: lean.ref stated item 3 only): new bundle integral_shuffle_character_trivial (items 1-3, from sum_shuffleEval_shufflePow, IsShuffleGroupLike.pow_eq, IsShuffleGroupLike.eq_zero_of_int); lean.ref repointed. Statement and proof unchanged." },
  ],
});
