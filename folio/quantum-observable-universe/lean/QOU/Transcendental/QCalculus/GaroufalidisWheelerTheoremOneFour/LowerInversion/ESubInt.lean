/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.LevelsAndLines
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SelfDuality.SwapCore

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `e_sub_int`

The continued cocycle of `S` on the lower half plane.

Archimedean step: T3 `e_sub_int`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst InLattice Resonant)

variable {n : ℕ}

theorem e_sub_int (x : ℂ) (m : ℤ) : e (x - m) = e x := by rw [e_sub, e_int, div_one]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
