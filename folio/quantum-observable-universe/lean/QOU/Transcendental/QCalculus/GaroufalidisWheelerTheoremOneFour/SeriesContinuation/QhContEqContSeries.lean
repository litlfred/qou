/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SeriesContinuation.QhContEqQhSeries

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `qhCont_eq_contSeries`

Continuation of the `q`-hypergeometric series in its argument, by the `q`-difference equation.

Archimedean step: T3 `qhCont_eq_contSeries`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι]

theorem qhCont_eq_contSeries {w : SeriesParam ι} (h : SeriesOK w) (h' : ArgOK w) {N : ℕ} (ht : ‖w.1‖ * ‖w.2.2.2‖ ^ N < 1) : qhCont w = contSeries N w := by
  by_cases h1 : ‖w.1‖ < 1
  · rw [qhCont_eq_qhSeries h1]; exact (contSeries_eq h h' (Nat.zero_le N) (by simpa using h1)).symm
  · rw [qhCont, if_neg h1]
    rcases le_total N ⌈‖w.1‖ / (1 - ‖w.2.2.2‖)⌉₊ with h2 | h2
    · exact contSeries_eq h h' h2 ht
    · exact (contSeries_eq h h' h2 (steps_enough h)).symm

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
