/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SeriesContinuation.QhSeriesSummable

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `norm_shiftParam_lt`

Continuation of the `q`-hypergeometric series in its argument, by the `q`-difference equation.

Archimedean step: T3 `norm_shiftParam_lt`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι]

theorem norm_shiftParam_lt {w : SeriesParam ι} (h : SeriesOK w) (ht : ‖w.1‖ < 1) (s : ℕ) : ‖(shiftParam w s).1‖ < 1 := by
  simp only [shiftParam, norm_mul, norm_pow]
  exact mul_lt_one_of_nonneg_of_lt_one_right (pow_le_one₀ (norm_nonneg _) h.2.1.le) (norm_nonneg _) ht

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
