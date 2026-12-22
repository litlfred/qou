import QOU.Nuclear.DecayLadderConventionDPositivity
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# Convention C with `Real.sqrt` (Transcendental companion)

Split from `QOU.Nuclear.DecayLadderConventionDPositivity` (bean `qou-dk7p`). That
file states convention C in the square-root variable `t`, `q = t²`. This file
keeps `z_C(q) = √q/(1+q)` and its reduction `zC_eq_zCt` to the `t` form at `t = √q`.

Per-theorem strangler (shard S1-nuclear): the readings at `z_C(q)` are the `t`-form lemmas at
`t = √q`: rewrite with `zC_eq_zCt` and apply `zCt_lt_half` or `ladderPhaseCoeff_pos_at_zCt`
with `one_lt_sqrt_of_one_lt`. The named copies (`zC_lt_half`, `ladderPhaseCoeff_pos_at_zC`,
`ladderPhaseCoeff_sign_separates_zC_zD`) are in the fsh-guts bin.

Archimedean step: T2 zC_eq_zCt
-/

namespace QOU.QBeta.DecayLadderConventionDPositivity

/-- The convention-C Markov parameter, `z_C(q) = √q/(1+q)`. -/
noncomputable def zC (q : ℝ) : ℝ := Real.sqrt q / (1 + q)

theorem zC_eq_zCt (q : ℝ) (hq : 0 ≤ q) : zC q = zCt (Real.sqrt q) := by
  unfold zC zCt
  rw [Real.sq_sqrt hq]

theorem one_lt_sqrt_of_one_lt {q : ℝ} (hq : 1 < q) : 1 < Real.sqrt q := by
  have : Real.sqrt 1 < Real.sqrt q := Real.sqrt_lt_sqrt zero_le_one hq
  simpa using this

end QOU.QBeta.DecayLadderConventionDPositivity
