/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RegularPoints.BPhPrime

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `seriesTau_eq`

Regular points, and the state integral at them.

Archimedean step: T3 `seriesTau_eq`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

theorem seriesTau_eq (z : ℂ) (p : Param n) (τ : ℂ) (j : Fin (n + 1)) : seriesTau (integralPoint z p τ) j = nodeParam (a p) (b τ p) (e τ) j (e z) := by
  have k : ∀ x, e (polePoint (shiftB τ p) τ j + x) = e τ * e x / e (shiftB τ p j) := fun x => by
    rw [← e_add, ← e_sub, polePoint, show 1 + τ - shiftB τ p j + x = 1 + (τ + x - shiftB τ p j) by ring, e_add 1, e_one, one_mul]
  simp only [seriesTau, integralPoint, nodeParam, k, e_shiftA, e_shiftB]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
