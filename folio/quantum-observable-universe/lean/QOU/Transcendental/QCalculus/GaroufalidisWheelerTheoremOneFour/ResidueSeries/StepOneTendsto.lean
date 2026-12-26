/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ResidueSeries.StepOneEq

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `stepOne_tendsto`

The state integral equals the series of its residues.

Archimedean step: T3 `stepOne_tendsto`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι]

theorem stepOne_tendsto {z τ : ℂ} {A B : ι → ℂ} (h : 0 < τ.im) (hB : GenericLower B τ) (j : ι) :
    Tendsto (stepOne z A B τ j) atTop (𝓝 (e ((z + ∑ i, (A i - B i)) / τ))) := by
  have : Tendsto (fun l : ℕ => e ((z + ∑ i, (A i - B i)) / τ) *
      ∏ i, (1 - e (-((polePoint B τ j + A i) / τ) + l * (-1 / τ))) / (1 - e (-((polePoint B τ j + B i) / τ) + l * (-1 / τ)))) atTop
      (𝓝 (e ((z + ∑ i, (A i - B i)) / τ) * ∏ i : ι, (1 / 1 : ℂ))) :=
    tendsto_const_nhds.mul (tendsto_finset_prod _ fun i _ => (e_shift_tendsto (dual_im h) _).div (e_shift_tendsto (dual_im h) _) one_ne_zero)
  simpa using this.congr fun l => (stepOne_eq h hB j l).symm

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
