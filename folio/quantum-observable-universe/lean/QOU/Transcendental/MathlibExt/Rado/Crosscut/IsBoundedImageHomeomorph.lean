/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import Schoenflies.JordanSchoenflies
import Schoenflies.JordanClosed
import Schoenflies.ModelCurve

/-!
# The crosscut theorem for an arbitrary arc: `isBounded_image_homeomorph`

One step of `QOU.Transcendental.MathlibExt.Rado.Crosscut`.

Archimedean step: T3 `isBounded_image_homeomorph`
-/

namespace MathlibExt.Rado

open Set Schoenflies Bornology unitInterval

/-! ### Homeomorphisms of the plane and the inside of a set -/

/-- A homeomorphism of the plane carries bounded sets to bounded sets. -/
theorem isBounded_image_homeomorph (F : Plane ≃ₜ Plane) {S : Set Plane} (hS : IsBounded S) :
    IsBounded (F '' S) :=
  ((hS.isCompact_closure).image F.continuous).isBounded.subset (image_mono subset_closure)

end MathlibExt.Rado
