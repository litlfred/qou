/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ScalarFormulas.StateIntegralEqResidueSum

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `prefactor_int`

The two scalar functions whose shifts give the cocycle of `S` and its inverse.

Archimedean step: T3 `prefactor_int`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

theorem prefactor_int (j : Fin (n + 1)) (z : ℂ) (p : Param n) (τ : ℂ) (m : ℤ) : prefactor j (z + m) p τ = prefactor j z p τ := by
  unfold prefactor; rw [e_add, e_int, mul_one]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
