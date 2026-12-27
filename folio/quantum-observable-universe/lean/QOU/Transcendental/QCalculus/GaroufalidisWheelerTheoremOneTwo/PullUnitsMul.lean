/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneTwo.PullUnitsOne

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.2, matrices of meromorphic functions: `pullUnits_mul`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2.

Archimedean step: T3 `pullUnits_mul`
-/

open MatrixGroups Module.End

namespace MeroRing

local notation "S" => (ModularGroup.S : SL(2, ℤ))

local notation "T" => (ModularGroup.T : SL(2, ℤ))

variable {r : ℕ}

theorem pullUnits_mul (g h : SL(2, ℤ)) (a : (MatMero r offReal)ˣ) : pullUnits (g * h) a = pullUnits h (pullUnits g a) :=
  Units.ext ((mapEnd_congr (ψ := (slashAct h).comp (slashAct g)) (slashAct_mul g h) a.1).trans (mapEnd_mapEnd _ _ a.1).symm)

end MeroRing
