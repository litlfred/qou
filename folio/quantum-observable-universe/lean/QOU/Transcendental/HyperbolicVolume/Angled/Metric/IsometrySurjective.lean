import QOU.Transcendental.HyperbolicVolume.Isometry.IsometryClassification

/-!
# Isometries of `ℍ³` are surjective

By the classification, an isometry is a matrix of `SL₂(ℂ)`, or such a matrix after `z ↦ z̄`.

Archimedean step: T3 isometry_surjective
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.HyperbolicVolume QOU.FluidDynamics

/-- **Isometries of `ℍ³` are surjective.** -/
theorem isometry_surjective {g : H3 → H3} (hg : Isometry g) : Function.Surjective g := by
  obtain ⟨h, hh⟩ := isometry_classification hg
  have hs : ∀ y, smulH h (smulH h⁻¹ y) = y := fun y => by
    rw [← smulH_mul, mul_inv_cancel, smulH_one]
  rcases hh with hh | hh
  · exact fun y => ⟨smulH h⁻¹ y, by rw [hh]; exact hs y⟩
  · exact fun y => ⟨conjH (smulH h⁻¹ y), by rw [hh]; simp only [conjH_conjH]; exact hs y⟩

end QOU.HyperbolicVolume.Angled
