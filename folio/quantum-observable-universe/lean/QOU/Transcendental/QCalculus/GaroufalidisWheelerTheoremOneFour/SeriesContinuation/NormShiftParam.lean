/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SeriesContinuation.QhSeriesRel

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `norm_shiftParam`

Continuation of the `q`-hypergeometric series in its argument, by the `q`-difference equation.

Archimedean step: T3 `norm_shiftParam`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι]

/-- one step of the continuation -/
noncomputable def contStep (f : SeriesParam ι → ℂ) (w : SeriesParam ι) : ℂ :=
  (∑ s ∈ Finset.range (Fintype.card ι + 1), (prodPoly w.2.2.1).coeff s * (w.2.2.2⁻¹) ^ s -
    ∑ s ∈ Finset.range (Fintype.card ι), ((prodPoly w.2.2.1).coeff (s + 1) * (w.2.2.2⁻¹) ^ (s + 1) - w.1 * (prodPoly w.2.1).coeff (s + 1)) * f (shiftParam w (s + 1))) /
    (1 - w.1)

/-- the continuation to `|t| < |q|^{-N}` -/
noncomputable def contSeries : ℕ → SeriesParam ι → ℂ
  | 0 => qhSeries
  | N + 1 => contStep (contSeries N)

theorem norm_shiftParam {w : SeriesParam ι} (s N : ℕ) (hq : ‖w.2.2.2‖ < 1) (h : ‖w.1‖ * ‖w.2.2.2‖ ^ (N + 1) < 1) :
    ‖(shiftParam w (s + 1)).1‖ * ‖(shiftParam w (s + 1)).2.2.2‖ ^ N < 1 := by
  refine lt_of_le_of_lt ?_ h
  simp only [shiftParam, norm_mul, norm_pow]
  calc _ = ‖w.2.2.2‖ ^ s * (‖w.1‖ * ‖w.2.2.2‖ ^ (N + 1)) := by ring
    _ ≤ 1 * (‖w.1‖ * ‖w.2.2.2‖ ^ (N + 1)) := by gcongr; exact pow_le_one₀ (norm_nonneg _) hq.le
    _ = _ := one_mul _

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
