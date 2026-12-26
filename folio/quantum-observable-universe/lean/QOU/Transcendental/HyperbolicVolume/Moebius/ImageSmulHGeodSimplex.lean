import QOU.Transcendental.HyperbolicVolume.Moebius.SmulHMapsTo

set_option autoImplicit false

/-!
# The Möbius action of SL₂(ℂ) on H³: `image_smulH_geodSimplex`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Moebius`.

Archimedean step: T3 `image_smulH_geodSimplex`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped ComplexConjugate

namespace QOU.HyperbolicVolume

/-- **`SL₂(ℂ)` carries geodesic simplices to geodesic simplices**:
`g · geodSimplex P = geodSimplex (g · P)`. -/
theorem image_smulH_geodSimplex (g : SL2) (P : Fin 4 → H3 ⊕ Option ℂ) :
    smulH g '' geodSimplex P = geodSimplex (smulV g ∘ P) := by
  apply Set.Subset.antisymm
  · rintro _ ⟨q, hq, rfl⟩; exact smulH_mapsTo g P hq
  · intro q hq
    refine ⟨smulH g⁻¹ q, ?_, ?_⟩
    · have := smulH_mapsTo g⁻¹ _ hq
      have hP : smulV g⁻¹ ∘ (smulV g ∘ P) = P := by
        funext i; simp only [Function.comp, ← smulV_mul, inv_mul_cancel, smulV_one]
      exact (congrArg geodSimplex hP) ▸ this
    · rw [← smulH_mul, mul_inv_cancel, smulH_one]

end QOU.HyperbolicVolume
