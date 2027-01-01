/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Crosscut.ImageInsideSubset

/-!
# The crosscut theorem for an arbitrary arc: `image_inside`

One step of `QOU.Transcendental.MathlibExt.Rado.Crosscut`.

Archimedean step: T3 `image_inside`
-/

namespace MathlibExt.Rado

open Set Schoenflies Bornology unitInterval

/-- **A homeomorphism of the plane carries the inside of a set onto the inside of its image.** -/
theorem image_inside (F : Plane ≃ₜ Plane) (K : Set Plane) : F '' inside K = inside (F '' K) := by
  refine (image_inside_subset F K).antisymm ?_
  have h := image_inside_subset F.symm (F '' K)
  have e : (F.symm : Plane → Plane) '' ((F : Plane → Plane) '' K) = K := by ext; simp
  rw [e] at h
  intro y hy
  exact ⟨F.symm y, h ⟨y, hy, rfl⟩, F.apply_symm_apply y⟩

end MathlibExt.Rado
