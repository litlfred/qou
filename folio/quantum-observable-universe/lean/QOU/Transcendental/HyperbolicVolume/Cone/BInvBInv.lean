import QOU.Transcendental.HyperbolicVolume.Cone.InvHMemIdealTet

set_option autoImplicit false

/-!
# Ideal tetrahedra as cones: `bInv_bInv`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Cone`.

Archimedean step: T3 `bInv_bInv`
-/

open MeasureTheory Set Complex QOU.FluidDynamics

namespace QOU.HyperbolicVolume

theorem bInv_bInv (v : Option ℂ) : bInv (bInv v) = v := by
  rcases v with _ | w
  · simp [bInv]
  · by_cases hw : w = 0
    · subst hw; simp [bInv]
    · have hn : 0 < ‖w‖ := norm_pos_iff.2 hw
      have h1 : (‖w‖ ^ 2)⁻¹ • w ≠ 0 := smul_ne_zero (by positivity) hw
      simp only [bInv, if_neg hw, if_neg h1]
      congr 1
      rw [norm_smul, Real.norm_eq_abs, abs_of_pos (by positivity), smul_smul]
      have : ((‖w‖ ^ 2)⁻¹ * ‖w‖) ^ 2 = (‖w‖ ^ 2)⁻¹ := by field_simp
      rw [this, inv_inv, mul_inv_cancel₀ (by positivity), one_smul]

end QOU.HyperbolicVolume
