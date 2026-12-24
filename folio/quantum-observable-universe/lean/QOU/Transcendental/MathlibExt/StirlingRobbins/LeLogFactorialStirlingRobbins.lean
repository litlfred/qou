import QOU.Transcendental.MathlibExt.StirlingRobbins.LeLogStirlingSeqSubLogSqrtPi
import Mathlib.Analysis.SpecialFunctions.Stirling

/-!
# `StirlingRobbins`, step 8 of 9: `le_log_factorial_stirling_robbins`

Split from `QOU.Transcendental.MathlibExt.StirlingRobbins` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 le_log_factorial_stirling_robbins
-/

namespace MathlibExt
open Real Filter Stirling
open scoped Topology Nat

/-- **Robbins' bounds, both sides.**  For `n ≠ 0`,

    n·log n − n + ½log n + ½log(2π) + 1/(12n+1)
      ≤ log n! ≤
    n·log n − n + ½log n + ½log(2π) + 1/(12n).

The lower bound strictly sharpens Mathlib's `Stirling.le_log_factorial_stirling`
(which has no `1/(12n+1)` term), and the upper bound has no Mathlib counterpart
at all.  Their gap is `1/(12n) − 1/(12n+1) = 1/(12n(12n+1)) = O(1/n²)`, which is
what `qou-mlgp` (A) needs: the `−(π/12N)cot θ` refinement requires the `1/(12k)`
term to `o(1/N)` accuracy, and either bound alone leaves an `O(1/N)` hole. -/
theorem le_log_factorial_stirling_robbins {n : ℕ} (hn : n ≠ 0) :
    (n : ℝ) * Real.log n - n + Real.log n / 2 + Real.log (2 * π) / 2
        + 1 / (12 * (n : ℝ) + 1)
      ≤ Real.log n ! := by
  have hnR : (0 : ℝ) < n := by exact_mod_cast Nat.pos_of_ne_zero hn
  have hkey := le_log_stirlingSeq_sub_log_sqrt_pi hn
  rw [log_stirlingSeq_formula n] at hkey
  have hsqrt : Real.log (Real.sqrt π) = Real.log π / 2 := Real.log_sqrt Real.pi_pos.le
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
