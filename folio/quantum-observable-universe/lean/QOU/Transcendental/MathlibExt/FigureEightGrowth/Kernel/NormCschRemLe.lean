import QOU.Transcendental.MathlibExt.FigureEightGrowth.Kernel.NormTwoSinhSub

/-!
# The kernel `1/(2 sinh (s/2)) - 1/s`: `norm_cschRem_le`

A step of `Kernel`.

Archimedean step: T3 norm_cschRem_le
-/

set_option autoImplicit false

open Complex Filter Topology
open MathlibExt.QPochhammerTheta (qPochInf)
open QOU.MathlibExt (cLiTwo)

namespace MathlibExt.FigureEightGrowth

theorem norm_cschRem_le {s : ℂ} (h : 0 < s.re) (h1 : ‖s‖ ≤ 1) : ‖cschRem s‖ ≤ ‖s‖ := by
  have hs : s ≠ 0 := by rintro rfl; simp at h
  have hp : 0 < ‖s‖ := norm_pos_iff.2 hs
  have a := norm_two_sinh_sub h1
  have b : ‖s‖ / 2 ≤ ‖2 * sinh (s / 2)‖ := by
    have := norm_sub_norm_le s (s - 2 * sinh (s / 2))
    rw [sub_sub_cancel, norm_sub_rev] at this
    have : ‖s‖ ^ 3 ≤ ‖s‖ := by nlinarith [mul_self_nonneg ‖s‖, mul_nonneg hp.le hp.le]
    linarith
  have h0 : 2 * sinh (s / 2) ≠ 0 := norm_pos_iff.1 (by linarith)
  unfold cschRem
  rw [inv_sub_inv h0 hs, norm_div, norm_mul, norm_sub_rev, div_le_iff₀ (by positivity)]
  refine a.trans ?_
  have := mul_le_mul_of_nonneg_left b (mul_nonneg hp.le hp.le)
  nlinarith

end MathlibExt.FigureEightGrowth
