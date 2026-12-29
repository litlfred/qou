/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Crosscut.ImageComplHomeomorph

/-!
# The crosscut theorem for an arbitrary arc: `image_inside_subset`

One step of `QOU.Transcendental.MathlibExt.Rado.Crosscut`.

Archimedean step: T3 `image_inside_subset`
-/

namespace MathlibExt.Rado

open Set Schoenflies Bornology unitInterval

/-- One direction of `image_inside`. -/
theorem image_inside_subset (F : Plane ≃ₜ Plane) (K : Set Plane) :
    F '' inside K ⊆ inside (F '' K) := by
  rintro _ ⟨x, ⟨hxK, hb⟩, rfl⟩
  refine ⟨fun h => hxK ((F.injective.mem_set_image).1 h), ?_⟩
  have hx : x ∈ Kᶜ := hxK
  have := F.image_connectedComponentIn hx
  rw [image_compl_homeomorph] at this
  rw [← this]
  exact isBounded_image_homeomorph F hb

end MathlibExt.Rado
