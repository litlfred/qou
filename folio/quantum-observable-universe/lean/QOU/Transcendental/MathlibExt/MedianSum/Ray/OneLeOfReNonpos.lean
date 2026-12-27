import QOU.Transcendental.MathlibExt.MedianSum.Ray.AbsImDivNormLe

/-!
# The ray integrals `∫ G(t) (t - w)^p dt`: `one_le_of_re_nonpos`

A step of `Ray`.

Archimedean step: T2 one_le_of_re_nonpos
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

theorem one_le_of_re_nonpos {v : ℂ} (hv : v.re ≤ 0) {r : ℝ} (hr : 0 ≤ r) : 1 ≤ ‖1 - v * r‖ := by
  refine le_trans ?_ (re_le_norm _)
  simp only [sub_re, one_re, mul_re, ofReal_re, ofReal_im, mul_zero, sub_zero]
  nlinarith [mul_nonneg_of_nonpos_of_nonpos hv (neg_nonpos.2 hr)]

end MathlibExt.MedianSum
