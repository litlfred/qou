import QOU.Nuclear.SilverRatioCounitExclusion
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# The silver-ratio evaluations at `ℝ` (Transcendental companion)

Split from `QOU.Nuclear.SilverRatioCounitExclusion` (bean `qou-dk7p`). That file
states the evaluations over an ordered field with `√2` a symbol `r`, `r² = 2`.
This file sets `r := Real.sqrt 2`.

Per-theorem strangler (shard S1-nuclear): the evaluations at `silver` are the generic lemmas at
`r = √2`, e.g. `silverOf_root sq_sqrt_two : silver ^ 2 − 2·silver − 1 = 0`,
`one_lt_silverOf sqrt_two_pos`, `epsNP_silverOf sq_sqrt_two`,
`bracket2half_silverOf sqrt_two_pos sq_sqrt_two` and
`silverOf_separates_target_from_control sqrt_two_pos sq_sqrt_two`. The named copies
(`silver_root`, `one_lt_silver`, …) are in the fsh-guts bin.

Archimedean step: T2 sq_sqrt_two
-/

namespace QOU.QBeta

/-- The silver ratio `1 + √2`, the positive root of `q² − 2q − 1`. -/
noncomputable def silver : ℝ := silverOf (Real.sqrt 2)

/-- `√2 > 0`, used throughout. -/
theorem sqrt_two_pos : (0 : ℝ) < Real.sqrt 2 :=
  Real.sqrt_pos.mpr (by norm_num)

/-- `(√2)² = 2`. -/
@[simp] theorem sq_sqrt_two : (Real.sqrt 2) ^ 2 = 2 := Real.sq_sqrt (by norm_num)

end QOU.QBeta
