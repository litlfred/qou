import QOU.Transcendental.HyperbolicVolume.Isometry.ConjHSmulH

/-!
# The isometries of H³: `exists_sq_eq_smulH`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.Isometry`.

Archimedean step: T3 `exists_sq_eq_smulH`
-/

set_option autoImplicit false

open MeasureTheory Set
open scoped ComplexConjugate
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- The square of an isometry of `H³` is a Möbius map of `SL₂(ℂ)`. -/
theorem exists_sq_eq_smulH (T : H3 ≃ᵢ H3) : ∃ g : SL2, T ^ 2 = isom g := by
  obtain ⟨g, h | h⟩ := isometry_classification T.isometry
  · exact ⟨g * g, IsometryEquiv.ext fun p => by
      rw [isom_apply, smulH_mul, ← h, ← h, sq]; rfl⟩
  · exact ⟨g * conjSL g, IsometryEquiv.ext fun p => by
      rw [isom_apply, smulH_mul, sq]
      change T (T p) = _
      rw [h, h, conjH_smulH, conjH_conjH]⟩

end QOU.HyperbolicVolume
