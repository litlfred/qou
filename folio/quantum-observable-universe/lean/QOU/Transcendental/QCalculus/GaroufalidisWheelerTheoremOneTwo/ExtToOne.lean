/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneTwo.SlashActMul

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.2 (c), the action of `SL(2, ℤ)`: `ExtTo.one`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `ExtTo.one`
-/

open Filter Topology MatrixGroups Module.End

open QOU.QCalculus.GaroufalidisWheelerSlash (jfac nfac actT jfac_mul actT_mul)

namespace MeroRing

variable {r : ℕ}

/-- The `r × r` matrices of meromorphic functions on `W`, as endomorphisms of the free module. -/
abbrev MatMero (r : ℕ) (W : Set (ℂ × ℂ)) : Type := Module.End (Mero W) (Fin r → Mero W)

/-- `a` extends to `W`. -/
def ExtTo (W : Set (ℂ × ℂ)) (h : offReal ⊆ W) (a : MatMero r offReal) : Prop :=
  ∃ F : MatMero r W, mapEnd (meroRes h) F = a

theorem ExtTo.one (W : Set (ℂ × ℂ)) (h : offReal ⊆ W) : ExtTo (r := r) W h 1 := ⟨1, map_one _⟩

end MeroRing
