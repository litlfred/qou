/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.Levels.NormEMono

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `e_add_nat`

The level of a point, the sum of its coordinates in the real basis `1`, `τ`.

Archimedean step: T3 `e_add_nat`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι]

theorem e_add_nat (x : ℂ) (n : ℕ) : e (x + n) = e x := by
  rw [e_add, show (n : ℂ) = ((n : ℤ) : ℂ) by simp, e_int, mul_one]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
