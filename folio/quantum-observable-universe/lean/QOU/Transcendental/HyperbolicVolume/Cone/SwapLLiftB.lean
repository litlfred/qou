import QOU.Transcendental.HyperbolicVolume.Cone.LiftHInvH

set_option autoImplicit false

/-!
# Ideal tetrahedra as cones: `swapL_liftB`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Cone`.

Archimedean step: T3 `swapL_liftB`
-/

open MeasureTheory Set Complex QOU.FluidDynamics

namespace QOU.HyperbolicVolume

theorem swapL_liftB (v : Option ℂ) :
    ∃ c : ℝ, 0 < c ∧ swapL (liftB v) = c • liftB (bInv v) := by
  rcases v with _ | w
  · exact ⟨1, one_pos, by simp [swapL, liftB, bInv]⟩
  · by_cases hw : w = 0
    · subst hw; exact ⟨1, one_pos, by simp [swapL, liftB, bInv]⟩
    · have hn : 0 < ‖w‖ := norm_pos_iff.2 hw
      refine ⟨‖w‖ ^ 2, by positivity, ?_⟩
      simp only [swapL, liftB, bInv, if_neg hw, LinearMap.coe_mk, AddHom.coe_mk, Prod.smul_mk,
        smul_eq_mul, mul_one]
      refine Prod.ext ?_ (Prod.ext ?_ rfl)
      · show (1 : ℝ) = ‖w‖ ^ 2 * ‖(‖w‖ ^ 2)⁻¹ • w‖ ^ 2
        rw [norm_smul, Real.norm_eq_abs, abs_of_pos (by positivity)]; field_simp
      · show w = ‖w‖ ^ 2 • ((‖w‖ ^ 2)⁻¹ • w)
        rw [smul_smul, mul_inv_cancel₀ (by positivity), one_smul]

end QOU.HyperbolicVolume
