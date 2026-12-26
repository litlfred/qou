/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LineDeformation.StateLineConst

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `e_sub`

The integrand under `y ↦ y + 1` and `y ↦ y + τ`.

Archimedean step: T3 `e_sub`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι]

theorem e_sub (x y : ℂ) : e (x - y) = e x / e y := by rw [sub_eq_add_neg, e_add, e_neg, div_eq_mul_inv]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
