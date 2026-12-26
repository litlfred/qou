/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RegularPoints.ADualParam

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `b_dualParam`

Regular points, and the state integral at them.

Archimedean step: T3 `b_dualParam`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

theorem b_dualParam (τ : ℂ) (p : Param n) (i : Fin (n + 1)) : b τ (dualParam τ p) i = e τ * e τ / b τ p i := by
  rw [← e_shiftB, shiftB_dualParam, ← e_shiftB, show 2 * (τ - 1) - shiftB τ p i = τ + τ - shiftB τ p i - ((2 : ℤ) : ℂ) by push_cast; ring, e_sub, e_int, div_one, e_sub, e_add]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
