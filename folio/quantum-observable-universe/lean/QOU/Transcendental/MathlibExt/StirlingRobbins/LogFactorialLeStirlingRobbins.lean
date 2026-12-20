import QOU.Transcendental.MathlibExt.StirlingRobbins.LogStirlingSeqSubLogSqrtPiLe
import Mathlib.Analysis.SpecialFunctions.Stirling

/-!
# `StirlingRobbins`, step 4 of 9: `log_factorial_le_stirling_robbins`

Split from `QOU.Transcendental.MathlibExt.StirlingRobbins` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 log_factorial_le_stirling_robbins
-/

namespace MathlibExt
open Real Filter Stirling
open scoped Topology Nat

/-- **Robbins' upper bound.**  For `n ≠ 0`,

    log n!  ≤  n·log n − n + ½·log n + ½·log(2π) + 1/(12n).

The exact counterpart of Mathlib's `Stirling.le_log_factorial_stirling`, with
the `1/(12n)` term its docstring records as missing.  Together the two pin
`log n!` to within `1/(12n)`. -/
theorem log_factorial_le_stirling_robbins {n : ℕ} (hn : n ≠ 0) :
    Real.log n ! ≤ (n : ℝ) * Real.log n - n + Real.log n / 2
      + Real.log (2 * π) / 2 + 1 / (12 * (n : ℝ)) := by
  have hnR : (0 : ℝ) < n := by exact_mod_cast Nat.pos_of_ne_zero hn
  have hkey := log_stirlingSeq_sub_log_sqrt_pi_le hn
  rw [log_stirlingSeq_formula n] at hkey
  have hsqrt : Real.log (Real.sqrt π) = Real.log π / 2 := by
    rw [Real.log_sqrt Real.pi_pos.le]
  have hlog2n : Real.log (2 * (n : ℝ)) = Real.log 2 + Real.log n :=
    Real.log_mul (by norm_num) (ne_of_gt hnR)
  have hlog2pi : Real.log (2 * π) = Real.log 2 + Real.log π :=
    Real.log_mul (by norm_num) (ne_of_gt Real.pi_pos)
  have hdiv : Real.log ((n : ℝ) / Real.exp 1) = Real.log n - 1 := by
    rw [Real.log_div (ne_of_gt hnR) (Real.exp_ne_zero 1), Real.log_exp]
  rw [hsqrt, hlog2n, hdiv] at hkey
  rw [hlog2pi]
  linarith
end MathlibExt
