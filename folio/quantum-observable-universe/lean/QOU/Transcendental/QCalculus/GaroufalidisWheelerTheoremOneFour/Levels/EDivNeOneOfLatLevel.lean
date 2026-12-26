/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.Levels.ENeOneOfLatLevel

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `e_div_ne_one_of_latLevel`

The level of a point, the sum of its coordinates in the real basis `1`, `τ`.

Archimedean step: T3 `e_div_ne_one_of_latLevel`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι]

theorem e_div_ne_one_of_latLevel {τ y : ℂ} (h : τ.im ≠ 0) (hy : ∀ n : ℤ, latLevel τ y ≠ n) : e (y / τ) ≠ 1 := fun h' => by
  have hτ : τ ≠ 0 := by rintro rfl; simp at h
  obtain ⟨n, hn⟩ := e_eq_one h'
  exact hy n (by rw [(div_eq_iff hτ).1 hn, latLevel_int_mul, latLevel_tau h, mul_one])

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
