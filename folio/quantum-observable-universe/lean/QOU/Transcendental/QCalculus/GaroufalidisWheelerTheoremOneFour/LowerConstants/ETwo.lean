/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerConstants.AInverseParam

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `e_two`

The constants of the solutions at `q` and at `q⁻¹`.

Archimedean step: T3 `e_two`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst InLattice Resonant)

open MathlibExt.QPochhammerTheta

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

variable {n : ℕ}

theorem e_two (τ : ℂ) : e (2 * τ) = e τ ^ 2 := by rw [two_mul, e_add, sq]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
