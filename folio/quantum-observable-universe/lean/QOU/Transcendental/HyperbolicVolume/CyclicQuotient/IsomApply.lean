import QOU.Transcendental.HyperbolicVolume.CyclicQuotient.VolEqTopOfSimilarity

/-!
# Quotients of H³ by one Möbius map: `isom_apply`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.CyclicQuotient`.

Archimedean step: T3 `isom_apply`
-/

set_option autoImplicit false

open MeasureTheory Set
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- `g ∈ SL₂(ℂ)` as an isometry of `H³`. -/
noncomputable def isom (g : SL2) : H3 ≃ᵢ H3 where
  toFun := smulH g
  invFun := smulH g⁻¹
  left_inv p := by rw [← smulH_mul, inv_mul_cancel, smulH_one]
  right_inv p := by rw [← smulH_mul, mul_inv_cancel, smulH_one]
  isometry_toFun := Isometry.of_dist_eq (dist_smulH g)

theorem isom_apply (g : SL2) (p : H3) : isom g p = smulH g p := rfl

end QOU.HyperbolicVolume
