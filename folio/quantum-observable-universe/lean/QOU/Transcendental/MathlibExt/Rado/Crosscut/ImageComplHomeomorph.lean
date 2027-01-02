/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Crosscut.IsBoundedImageHomeomorph

/-!
# The crosscut theorem for an arbitrary arc: `image_compl_homeomorph`

One step of `QOU.Transcendental.MathlibExt.Rado.Crosscut`.

Archimedean step: T3 `image_compl_homeomorph`
-/

namespace MathlibExt.Rado

open Set Schoenflies Bornology unitInterval

/-- A homeomorphism of the plane maps the complement of `K` onto the complement of `F '' K`. -/
theorem image_compl_homeomorph (F : Plane ≃ₜ Plane) (K : Set Plane) : F '' Kᶜ = (F '' K)ᶜ :=
  F.toEquiv.image_compl K

end MathlibExt.Rado
