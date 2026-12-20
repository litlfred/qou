import QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule.ReLogNegSqOfImNeg
import QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule
import QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule.SumReflectionOfBranch
import QOU.Core.FiveTwoSaddleSumRule

/-!
# `FiveTwoSaddleSumRule`, step 7 of 11: `re_log_neg_sq_of_pos_real`

Split from `QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 re_log_neg_sq_of_pos_real
-/


namespace FiveTwo

open Complex


/-- `Re(Log(−x)²)` on the positive real axis. -/
theorem re_log_neg_sq_of_pos_real {x : ℝ} (hx : 0 < x) :
    (Complex.log (-(x : ℂ)) ^ 2).re = Real.log x ^ 2 - Real.pi ^ 2 := by
  have hcast : (-(x : ℂ)) = ((-x : ℝ) : ℂ) := by push_cast; ring
  have hre : (Complex.log (-(x : ℂ))).re = Real.log x := by
    rw [Complex.log_re, norm_neg, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hx]
  have him : (Complex.log (-(x : ℂ))).im = Real.pi := by
    rw [Complex.log_im, hcast, Complex.arg_ofReal_of_neg (by linarith : (-x : ℝ) < 0)]
  rw [pow_two, Complex.mul_re, hre, him]
  ring


end FiveTwo
