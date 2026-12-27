/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneTwo.ExtToOne

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.2 (c), the action of `SL(2, ℤ)`: `ExtTo.mul`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `ExtTo.mul`
-/

open Filter Topology MatrixGroups Module.End

open QOU.QCalculus.GaroufalidisWheelerSlash (jfac nfac actT jfac_mul actT_mul)

namespace MeroRing

variable {r : ℕ}

theorem ExtTo.mul {W : Set (ℂ × ℂ)} {h : offReal ⊆ W} {a b : MatMero r offReal} (ha : ExtTo W h a)
    (hb : ExtTo W h b) : ExtTo W h (a * b) := by
  obtain ⟨F, rfl⟩ := ha; obtain ⟨G, rfl⟩ := hb; exact ⟨F * G, map_mul _ _ _⟩

end MeroRing
