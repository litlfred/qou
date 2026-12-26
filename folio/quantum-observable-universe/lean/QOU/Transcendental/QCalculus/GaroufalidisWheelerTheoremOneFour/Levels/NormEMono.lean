/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.Levels.IntegrandAddOnePrime

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `norm_e_mono`

The level of a point, the sum of its coordinates in the real basis `1`, `τ`.

Archimedean step: T3 `norm_e_mono`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι]

theorem norm_e_mono {x y : ℂ} (h : y.im ≤ x.im) : ‖e x‖ ≤ ‖e y‖ := by
  rw [norm_e, norm_e]; refine Real.exp_le_exp.2 (neg_le_neg ?_); have := Real.pi_pos; gcongr

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
