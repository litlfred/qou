import QOU.Transcendental.MathlibExt.MedianSum.Ray.FactorEq

/-!
# The ray integrals `∫ G(t) (t - w)^p dt`: `factor_mem_slitPlane`

A step of `Ray`.

Archimedean step: T2 factor_mem_slitPlane
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

theorem factor_mem_slitPlane {w : ℂ} {β : ℝ} (h : -(w * exp (-(β * I))) ∈ slitPlane) (x : ℝ) :
    1 - w * exp (-(x + β * I)) ∈ slitPlane := by
  rw [factor_eq]
  have hr := Real.exp_pos (-x)
  rcases h with h | h
  · left
    simp only [neg_re] at h
    simp only [sub_re, one_re, mul_re (w * _), ofReal_re, ofReal_im, mul_zero, sub_zero]
    nlinarith
  · right
    simp only [neg_im, ne_eq, neg_eq_zero] at h
    simp only [sub_im, one_im, mul_im (w * _), ofReal_re, ofReal_im, mul_zero, zero_sub, zero_add]
    exact neg_ne_zero.2 (mul_ne_zero h hr.ne')

end MathlibExt.MedianSum
