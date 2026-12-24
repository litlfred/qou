/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.PoleFamilies.PolePointEPrime

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `continuous_latLevel`

The poles of the integrand, for generic lower parameters.

Archimedean step: T3 `continuous_latLevel`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι]

theorem continuous_latLevel (τ : ℂ) : Continuous (latLevel τ) := by unfold latLevel; fun_prop

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
