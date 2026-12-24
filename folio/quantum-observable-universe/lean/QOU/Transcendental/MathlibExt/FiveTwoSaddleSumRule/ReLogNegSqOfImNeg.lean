import QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule.ReLogNegSqOfImPos
import QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule
import QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule.SumReflectionOfBranch
import QOU.Core.FiveTwoSaddleSumRule

/-!
# `FiveTwoSaddleSumRule`, step 6 of 11: `re_log_neg_sq_of_im_neg`

Split from `QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 re_log_neg_sq_of_im_neg
-/


namespace FiveTwo

open Complex


/-- `Re(Log(−z)²)` below the real axis. -/
theorem re_log_neg_sq_of_im_neg {z : ℂ} (hz : z.im < 0) :
    (Complex.log (-z) ^ 2).re
      = Real.log ‖z‖ ^ 2 - (Complex.arg z + Real.pi) ^ 2 := by
  have hre : (Complex.log (-z)).re = Real.log ‖z‖ := by
    rw [Complex.log_re, norm_neg]
  have him : (Complex.log (-z)).im = Complex.arg z + Real.pi := by
    rw [Complex.log_im, Complex.arg_neg_eq_arg_add_pi_of_im_neg hz]
  rw [pow_two, Complex.mul_re, hre, him]
  ring


end FiveTwo
