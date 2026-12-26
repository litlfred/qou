import QOU.Transcendental.HyperbolicVolume.Generators.VolPresJm
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume

set_option autoImplicit false

/-!
# SL₂(ℂ) preserves hyperbolic volume: `vol_image_smulH`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Generators`.

Archimedean step: T3 `vol_image_smulH`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped ComplexConjugate

namespace QOU.HyperbolicVolume

/-- **`SL₂(ℂ)` preserves hyperbolic volume**: `vol (g · S) = vol S` for every set `S`. -/
theorem vol_image_smulH (g : SL2) (S : Set H3) : H3.vol (smulH g '' S) = H3.vol S := by
  by_cases hγ : e10 (ent g) = 0
  · have hα : e00 (ent g) ≠ 0 := by
      intro h; have := det_SL g; rw [h, hγ] at this; simp at this
    rw [factor_upper g hγ hα]
    exact volPres_smulH_mul (volPres_Dm _ hα) (volPres_Tm _) S
  · rw [factor_lower g hγ]
    exact volPres_smulH_mul (volPres_Tm _)
      (volPres_smulH_mul volPres_Jm (volPres_smulH_mul (volPres_Dm _ hγ) (volPres_Tm _))) S

end QOU.HyperbolicVolume
