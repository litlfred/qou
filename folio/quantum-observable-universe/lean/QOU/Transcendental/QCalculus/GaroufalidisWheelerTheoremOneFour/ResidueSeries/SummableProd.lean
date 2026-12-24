/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.LevelsAndLines
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.StripResidues.StateLineStrip

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `summable_prod`

The state integral equals the series of its residues.

Archimedean step: T3 `summable_prod`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι]

theorem summable_prod {c : ℕ → ℂ} {t : ℂ} (h : Tendsto c atTop (𝓝 t)) (ht : ‖t‖ < 1) :
    Summable fun k => ‖∏ l ∈ Finset.range k, c l‖ := by
  obtain ⟨r, hr1, hr2⟩ := exists_between ht
  refine summable_of_ratio_norm_eventually_le hr2 ?_
  filter_upwards [h.norm.eventually (gt_mem_nhds hr1)] with n hn
  rw [Finset.prod_range_succ, norm_norm, norm_norm, norm_mul, mul_comm]
  exact mul_le_mul_of_nonneg_right hn.le (norm_nonneg _)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
