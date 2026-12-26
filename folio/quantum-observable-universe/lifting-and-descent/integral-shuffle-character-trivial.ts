import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:integral-shuffle-character-trivial",
  title: "A shuffle group-like series with integer coefficients is trivial",
  lean: { ref: "qou:QOU.Torsion.ChenMultiplicativeIntegralBridge.IsShuffleGroupLike.eq_zero_of_int",
    validation: "not_checked",
  },
  uses: ["prop:chen-signature-group-like"],
  proofs: ["prf:integral-shuffle-character-trivial"],
  tags: ["shuffle-algebra", "divided-powers", "integrality", "chen-signature"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "New block for the Lean module QOU/LiftingDescent/ShuffleDividedPowers.lean (bean qou-wka6): sum_shuffleEval_comm, shufflePow, sum_shuffleEval_shufflePow, IsShuffleGroupLike.pow_eq, int_eq_zero_of_factorial_dvd_pow, IsShuffleGroupLike.eq_zero_of_int (bean qou-658f; owner tapped \"Style is good, do the rest\" on 2026-12-25). No sorry, no axiom." },
  ],
});
