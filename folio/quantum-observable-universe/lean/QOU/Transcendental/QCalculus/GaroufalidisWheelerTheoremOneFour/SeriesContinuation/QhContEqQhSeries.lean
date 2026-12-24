/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SeriesContinuation.ExistsN

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `qhCont_eq_qhSeries`

Continuation of the `q`-hypergeometric series in its argument, by the `q`-difference equation.

Archimedean step: T3 `qhCont_eq_qhSeries`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι]

theorem qhCont_eq_qhSeries {w : SeriesParam ι} (ht : ‖w.1‖ < 1) : qhCont w = qhSeries w := if_pos ht

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
