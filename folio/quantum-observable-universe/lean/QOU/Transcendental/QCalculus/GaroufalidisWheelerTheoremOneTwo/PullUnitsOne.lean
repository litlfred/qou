/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneTwo.ExtendsOfS

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.2, matrices of meromorphic functions: `pullUnits_one`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2.

Archimedean step: T3 `pullUnits_one`
-/

open MatrixGroups Module.End

namespace MeroRing

local notation "S" => (ModularGroup.S : SL(2, ℤ))

local notation "T" => (ModularGroup.T : SL(2, ℤ))

variable {r : ℕ}

/-- `F|γ = F ∘ γ` on the invertible matrices of meromorphic functions. -/
noncomputable def pullUnits (γ : SL(2, ℤ)) : (MatMero r offReal)ˣ →* (MatMero r offReal)ˣ :=
  Units.map (mapEnd (slashAct γ) : MatMero r offReal →+* MatMero r offReal).toMonoidHom

theorem pullUnits_one (a : (MatMero r offReal)ˣ) : pullUnits 1 a = a :=
  Units.ext ((mapEnd_congr (ψ := RingHom.id _) slashAct_one a.1).trans (mapEnd_id a.1))

end MeroRing
