/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ResidueSeries.SummableProd

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `e_shift_tendsto`

The state integral equals the series of its residues.

Archimedean step: T3 `e_shift_tendsto`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι]

theorem e_shift_tendsto {ω : ℂ} (h : 0 < ω.im) (x : ℂ) : Tendsto (fun l : ℕ => 1 - e (x + l * ω)) atTop (𝓝 1) := by
  have h1 := ((tendsto_pow_atTop_nhds_zero_of_norm_lt_one (norm_e_lt h)).const_mul (e x)).const_sub 1
  rw [mul_zero, sub_zero] at h1
  refine h1.congr fun l => ?_
  rw [e_add, e_nat_mul]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
