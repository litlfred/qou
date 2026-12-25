import QOU.Transcendental.HyperbolicVolume.Generators.VolPresDm

set_option autoImplicit false

/-!
# SL₂(ℂ) preserves hyperbolic volume: `volPres_Jm`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Generators`.

Archimedean step: T3 `volPres_Jm`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped ComplexConjugate

namespace QOU.HyperbolicVolume

theorem volPres_Jm : VolPres (smulH Jm) := by
  have : smulH Jm = linH negConj one_pos ∘ invH := funext smulH_Jm
  rw [this]
  have hdet : |LinearMap.det (negConj : ℂ →ₗ[ℝ] ℂ)| = 1 ^ 2 := by
    have h : (negConj : ℂ →ₗ[ℝ] ℂ) * (negConj : ℂ →ₗ[ℝ] ℂ) = 1 :=
      LinearMap.ext fun z => by simp [negConj]
    have hsq : LinearMap.det (negConj : ℂ →ₗ[ℝ] ℂ) ^ 2 = 1 := by
      rw [sq, ← map_mul, h, map_one]
    rw [one_pow, ← abs_one, ← sq_eq_sq_iff_abs_eq_abs, hsq, one_pow]
  exact VolPres.comp (vol_image_linH negConj one_pos hdet)
    (vol_image_of_inverse invH_invH invH_invH measurable_invH measurable_invH
      (fun S hS => vol_image_invH hS))

end QOU.HyperbolicVolume
