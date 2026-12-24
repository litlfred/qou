/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ResidueSeries.EShiftTendsto

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `stepTau_tendsto`

The state integral equals the series of its residues.

Archimedean step: T3 `stepTau_tendsto`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι]

theorem stepTau_tendsto {z τ : ℂ} {A B : ι → ℂ} (h : 0 < τ.im) (j : ι) : Tendsto (stepTau z A B τ j) atTop (𝓝 (e z)) := by
  have : Tendsto (stepTau z A B τ j) atTop (𝓝 (e z * ∏ i : ι, (1 / 1 : ℂ))) :=
    tendsto_const_nhds.mul (tendsto_finset_prod _ fun i _ => (e_shift_tendsto h _).div (e_shift_tendsto h _) one_ne_zero)
  simpa using this

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
