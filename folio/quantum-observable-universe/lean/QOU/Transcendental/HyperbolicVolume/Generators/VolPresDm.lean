import QOU.Transcendental.HyperbolicVolume.Generators.VolPresTm

set_option autoImplicit false

/-!
# SL₂(ℂ) preserves hyperbolic volume: `volPres_Dm`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Generators`.

Archimedean step: T3 `volPres_Dm`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped ComplexConjugate

namespace QOU.HyperbolicVolume

theorem volPres_Dm (l : ℂ) (hl : l ≠ 0) : VolPres (smulH (Dm l hl)) := by
  have : smulH (Dm l hl) = linH (mulE (l ^ 2) (pow_ne_zero 2 hl)) (pow_pos (norm_pos_iff.2 hl) 2) :=
    funext (smulH_Dm l hl)
  rw [this]
  refine vol_image_linH _ _ ?_
  have hdet : LinearMap.det (mulE (l ^ 2) (pow_ne_zero 2 hl) : ℂ →ₗ[ℝ] ℂ) = Complex.normSq (l ^ 2) := by
    rw [← Algebra.norm_complex_apply, Algebra.norm_apply]
    congr 1
  rw [hdet, abs_of_nonneg (Complex.normSq_nonneg _), Complex.normSq_eq_norm_sq, norm_pow]

end QOU.HyperbolicVolume
