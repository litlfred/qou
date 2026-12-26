/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.LevelsAndLines
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.QuasiPeriods.IterBound

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `e_ne_one_of_latLevel`

The level of a point, the sum of its coordinates in the real basis `1`, `τ`.

Archimedean step: T3 `e_ne_one_of_latLevel`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι]

/-- a number of non-integral level is not an integer combination of `1` and `τ` -/
theorem e_ne_one_of_latLevel {τ y : ℂ} (hy : ∀ n : ℤ, latLevel τ y ≠ n) : e y ≠ 1 := fun h => by
  obtain ⟨n, hn⟩ := e_eq_one h
  exact hy n (by rw [hn, latLevel_int])

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
