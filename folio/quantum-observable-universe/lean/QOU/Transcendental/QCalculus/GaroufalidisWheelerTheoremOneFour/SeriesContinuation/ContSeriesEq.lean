/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SeriesContinuation.ContSeriesAna

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `contSeries_eq`

Continuation of the `q`-hypergeometric series in its argument, by the `q`-difference equation.

Archimedean step: T3 `contSeries_eq`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι]

theorem contSeries_eq {w : SeriesParam ι} (h : SeriesOK w) (h' : ArgOK w) {N M : ℕ} (hNM : N ≤ M) (ht : ‖w.1‖ * ‖w.2.2.2‖ ^ N < 1) : contSeries M w = contSeries N w := by
  induction M, hNM using Nat.le_induction with
  | base => rfl
  | succ M hM ih =>
    refine (contSeries_succ M h h' (lt_of_le_of_lt ?_ ht)).trans ih
    exact mul_le_mul_of_nonneg_left (pow_le_pow_of_le_one (norm_nonneg _) h.2.1.le hM) (norm_nonneg _)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
