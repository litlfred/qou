import QOU.Transcendental.MathlibExt.FigureEightGrowth.Kernel.NormCschRemLe

/-!
# The kernel `1/(2 sinh (s/2)) - 1/s`: `norm_cschRem_le'`

A step of `Kernel`.

Archimedean step: T3 norm_cschRem_le'
-/

set_option autoImplicit false

open Complex Filter Topology
open MathlibExt.QPochhammerTheta (qPochInf)
open QOU.MathlibExt (cLiTwo)

namespace MathlibExt.FigureEightGrowth

theorem norm_cschRem_le' {s : ℂ} (h : 0 < s.re) : ‖cschRem s‖ ≤ 2 / s.re := by
  have a := norm_sinh_ge (s / 2) (by simp; linarith)
  have hr : (s / 2).re = s.re / 2 := by simp
  rw [hr] at a
  unfold cschRem
  refine (norm_sub_le _ _).trans ?_
  rw [norm_inv, norm_inv, norm_mul, Complex.norm_ofNat]
  have h1 : (2 * ‖sinh (s / 2)‖)⁻¹ ≤ s.re⁻¹ := inv_anti₀ h (by linarith)
  have h2 : ‖s‖⁻¹ ≤ s.re⁻¹ := inv_anti₀ h (re_le_norm s)
  have h3 : 2 / s.re = s.re⁻¹ + s.re⁻¹ := by ring
  rw [h3]; exact add_le_add h1 h2

end MathlibExt.FigureEightGrowth
