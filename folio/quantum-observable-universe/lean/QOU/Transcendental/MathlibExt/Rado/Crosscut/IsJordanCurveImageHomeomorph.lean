/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Crosscut.ImageInside

/-!
# The crosscut theorem for an arbitrary arc: `isJordanCurve_image_homeomorph`

One step of `QOU.Transcendental.MathlibExt.Rado.Crosscut`.

Archimedean step: T3 `isJordanCurve_image_homeomorph`
-/

namespace MathlibExt.Rado

open Set Schoenflies Bornology unitInterval

/-- The image of a Jordan curve under a homeomorphism of the plane is a Jordan curve. -/
theorem isJordanCurve_image_homeomorph {C : Set Plane} (hC : IsJordanCurve C)
    (F : Plane ≃ₜ Plane) : IsJordanCurve (F '' C) := by
  obtain ⟨f, hf, rfl⟩ := hC
  refine ⟨F ∘ f, ⟨F.continuous.comp_continuousOn hf.continuousOn, ?_, ?_⟩, by rw [image_comp]⟩
  · simp [hf.closes]
  · exact F.injective.comp_injOn hf.injOn

end MathlibExt.Rado
