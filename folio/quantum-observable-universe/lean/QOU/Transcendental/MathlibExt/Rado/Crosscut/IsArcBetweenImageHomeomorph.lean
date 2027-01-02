/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Crosscut.IsJordanCurveImageHomeomorph

/-!
# The crosscut theorem for an arbitrary arc: `isArcBetween_image_homeomorph`

One step of `QOU.Transcendental.MathlibExt.Rado.Crosscut`.

Archimedean step: T3 `isArcBetween_image_homeomorph`
-/

namespace MathlibExt.Rado

open Set Schoenflies Bornology unitInterval

/-- The image of an arc under a homeomorphism of the plane is an arc. -/
theorem isArcBetween_image_homeomorph {A : Set Plane} {p q : Plane} (hA : IsArcBetween A p q)
    (F : Plane ≃ₜ Plane) : IsArcBetween (F '' A) (F p) (F q) := by
  obtain ⟨f, hfc, hfi, hfim, hf0, hf1⟩ := hA
  exact ⟨F ∘ f, F.continuous.comp_continuousOn hfc, F.injective.comp_injOn hfi,
    by rw [image_comp, hfim], by simp [hf0], by simp [hf1]⟩

end MathlibExt.Rado
