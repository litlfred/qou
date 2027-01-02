import QOU.Transcendental.MathlibExt.MedianSum.MomentEq.HasSumDualFn

/-!
# Moments and the Dirichlet series of the second expansion: `norm_dualFn_le`

A step of `MomentEq`.

Archimedean step: T2 norm_dualFn_le
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology Asymptotics

namespace MathlibExt.MedianSum

theorem norm_dualFn_le {G : ℂ → ℂ} (hG : RayDecay G) (p : ℝ) : ∃ C ε : ℝ, 0 < ε ∧ 0 ≤ C ∧
    ∀ s : ℝ, 0 < s → ‖dualFn G p s‖ ≤ C * (Real.exp (-ε * (s⁻¹ + s)) * s ^ (-(p + 2))) := by
  obtain ⟨C, ε, hε, hC, h⟩ := norm_G_le hG one_pos
  refine ⟨C, ε, hε, hC, fun s hs => ?_⟩
  have h1 := h (zs (Real.pi / 2) s) (by rw [im_zs]; simp)
  have hre : (zs (Real.pi / 2) s).re = -Real.log s := by simp [zs]
  rw [hre, Real.exp_neg, Real.exp_log hs, inv_inv] at h1
  rw [dualFn, norm_mul, norm_exp]
  have h2 : ((p + 2 : ℂ) * zs (Real.pi / 2) s).re = Real.log s * (-(p + 2)) := by
    rw [show (p + 2 : ℂ) = ((p + 2 : ℝ) : ℂ) by push_cast; rfl, re_ofReal_mul, hre]; ring
  rw [h2, ← Real.rpow_def_of_pos hs, ← mul_assoc]
  gcongr

end MathlibExt.MedianSum
