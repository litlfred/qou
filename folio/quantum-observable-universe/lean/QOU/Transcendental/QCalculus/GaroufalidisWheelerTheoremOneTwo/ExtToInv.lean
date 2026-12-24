/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneTwo.ExtToMono

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.2 (c), the action of `SL(2, ℤ)`: `ExtTo.inv`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `ExtTo.inv`
-/

open Filter Topology MatrixGroups Module.End

open QOU.QCalculus.GaroufalidisWheelerSlash (jfac nfac actT jfac_mul actT_mul)

namespace MeroRing

variable {r : ℕ}

/-- The inverse of a function that extends, extends. -/
theorem ExtTo.inv {W : Set (ℂ × ℂ)} {h : offReal ⊆ W} {a : (MatMero r offReal)ˣ} (ha : ExtTo W h a.1) :
    ExtTo W h (a⁻¹).1 := by
  obtain ⟨F, hF⟩ := ha
  have hu : IsUnit F := isUnit_of_mapEnd (fun a => isUnit_of_meroRes h (subset_closure W)) (hF ▸ a.isUnit)
  obtain ⟨u, rfl⟩ := hu
  refine ⟨(u⁻¹).1, ?_⟩
  have : Units.map (mapEnd (meroRes h) : _ →+* _).toMonoidHom u = a := Units.ext hF
  rw [← this]; rfl

end MeroRing
