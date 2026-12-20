import QOU.Transcendental.Nuclear.FiveTwoExtendIdentification

/-!
# `FiveTwoExtendIdentification`, step 2 of 9: `re_log_mul_log_one_sub`

Split from `QOU.Transcendental.Nuclear.FiveTwoExtendIdentification` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 re_log_mul_log_one_sub
-/

namespace QOU.QBeta.FiveTwoExtendIdentification

open QOU.MathlibExt QOU.Archimedean _root_.DilogReflection _root_.ConstantOffOnePoint FiveTwoRogersExtend

open FiveTwoRogersReflection

/-- **The real part of `log x · log(1−x)` for `x < 0`.** The `iπ` in `log x`
meets a *real* `log(1−x)`, so it drops out of the real part — harmlessly, and
because the partner is real, not because the cut was avoided. -/
theorem re_log_mul_log_one_sub {x : ℝ} (hx : x < 0) :
    (Complex.log (x : ℂ) * Complex.log (1 - (x : ℂ))).re
      = Real.log (-x) * Real.log (1 - x) := by
  have h1x : (0 : ℝ) < 1 - x := by linarith
  have hcast : (1 : ℂ) - (x : ℂ) = (((1 - x : ℝ)) : ℂ) := by push_cast; ring
  rw [hcast, ← Complex.ofReal_log h1x.le, mul_comm, Complex.re_ofReal_mul,
    Complex.log_re, Complex.norm_real, Real.norm_eq_abs, abs_of_neg hx]
  ring

end QOU.QBeta.FiveTwoExtendIdentification
