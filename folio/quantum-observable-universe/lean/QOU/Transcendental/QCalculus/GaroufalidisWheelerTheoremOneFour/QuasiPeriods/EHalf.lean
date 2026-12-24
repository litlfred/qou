/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.QuasiPeriods.ESub

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `e_half`

The integrand under `y ↦ y + 1` and `y ↦ y + τ`.

Archimedean step: T3 `e_half`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι]

theorem e_half : e (1 / 2) = -1 := by
  unfold QOU.QCalculus.GaroufalidisWheelerSlash.e; rw [← exp_pi_mul_I]; congr 1; ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
