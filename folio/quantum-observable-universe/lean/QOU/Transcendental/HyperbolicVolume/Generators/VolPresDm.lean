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
  rw [det_mulE, abs_of_nonneg (Complex.normSq_nonneg _), Complex.normSq_eq_norm_sq, norm_pow]

end QOU.HyperbolicVolume
