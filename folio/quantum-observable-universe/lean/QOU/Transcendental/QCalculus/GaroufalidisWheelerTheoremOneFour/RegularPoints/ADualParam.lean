/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.LevelsAndLines
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SecondPrefactorIdentity.UEq

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `a_dualParam`

Regular points, and the state integral at them.

Archimedean step: T3 `a_dualParam`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

theorem a_dualParam (τ : ℂ) (p : Param n) (i : Fin (n + 1)) : a (dualParam τ p) i = e τ / a p i := by
  simp only [a, dualParam]; rw [show τ - 1 - p.1 i = τ - p.1 i - 1 by ring, e_sub, e_sub, e_one, div_one]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
