import QOU.Transcendental.QCalculus.ComplexDilogarithmSlit

/-!
# The sign of the imaginary part of the dilogarithm

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 im_dilog_nonneg
-/

set_option autoImplicit false

namespace Complex.StateHeight

open MeasureTheory Set Filter Topology

open QOU.MathlibExt in
/-- The dilogarithm maps the upper half plane to itself. -/
theorem im_dilog_nonneg {y : ℂ} (hy : 0 < y.im) : 0 ≤ (cLiTwoExt y).im := by
  have i := intervalIntegrable_log_one_sub_div_of_notCut (y := y) (Or.inl hy.ne')
  have h := imCLM.intervalIntegral_comp_comm i
  simp only [imCLM_apply] at h
  rw [cLiTwoExt, neg_im, ← h, ← intervalIntegral.integral_neg]
  refine intervalIntegral.integral_nonneg zero_le_one fun u hu => ?_
  rw [div_ofReal_im, log_im, ← neg_div]
  refine div_nonneg (neg_nonneg.2 ?_) hu.1
  rcases eq_or_lt_of_le hu.1 with h0 | h0
  · simp [← h0]
  · refine (arg_neg_iff.2 ?_).le
    rw [sub_im, one_im, im_mul_ofReal]
    nlinarith

end Complex.StateHeight
