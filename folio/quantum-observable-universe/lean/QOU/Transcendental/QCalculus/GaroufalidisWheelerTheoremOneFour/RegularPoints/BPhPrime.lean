/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RegularPoints.APhPrime

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `b_ph'`

Regular points, and the state integral at them.

Archimedean step: T3 `b_ph'`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

theorem b_ph' {τ : ℂ} (h0 : τ ≠ 0) (p : Param n) (i : Fin (n + 1)) :
    b (-1 / τ) (τ⁻¹ • dualParam τ p) i = e (-1 / τ) * e (-1 / τ) / b (-1 / τ) (τ⁻¹ • p) i := by
  rw [← e_FB' h0, ← e_FB' h0, shiftB_dualParam, ← e_add, ← e_sub, show (2 * (τ - 1) - shiftB τ p i) / τ = ((2 : ℤ) : ℂ) + (-1 / τ + -1 / τ - shiftB τ p i / τ) by push_cast; field_simp; ring,
    e_add ((2 : ℤ) : ℂ), e_int, one_mul]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
