/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RegularPoints.BDualParam

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `a_ph'`

Regular points, and the state integral at them.

Archimedean step: T3 `a_ph'`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

theorem a_ph' {τ : ℂ} (h0 : τ ≠ 0) (p : Param n) (i : Fin (n + 1)) : a (τ⁻¹ • dualParam τ p) i = e (-1 / τ) / a (τ⁻¹ • p) i := by
  rw [← e_FA', ← e_FA', ← e_sub, shiftA_dualParam, show (τ - 3 - shiftA p i + 1) / τ = 1 + (-1 / τ - (shiftA p i + 1) / τ) by field_simp; ring, e_add 1, e_one, one_mul]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
