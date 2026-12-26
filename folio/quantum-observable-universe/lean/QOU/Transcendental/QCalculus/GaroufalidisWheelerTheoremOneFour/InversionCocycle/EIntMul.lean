/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ScalarFormulas.CocycleScalarEq

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `e_int_mul`

The cocycle of `S` and its inverse as matrices of shifts of the scalar functions.

Archimedean step: T3 `e_int_mul`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

theorem e_int_mul (m : ℤ) (x : ℂ) : e (m * x) = e x ^ m := by
  unfold QOU.QCalculus.GaroufalidisWheelerSlash.e; rw [← exp_int_mul]; congr 1; ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
