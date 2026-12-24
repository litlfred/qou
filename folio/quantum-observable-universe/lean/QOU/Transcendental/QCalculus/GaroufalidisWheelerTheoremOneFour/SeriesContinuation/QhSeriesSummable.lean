/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SeriesContinuation.ShiftParamOk

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `qhSeries_summable`

Continuation of the `q`-hypergeometric series in its argument, by the `q`-difference equation.

Archimedean step: T3 `qhSeries_summable`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι]

theorem qhSeries_summable {w : SeriesParam ι} (h : SeriesOK w) (ht : ‖w.1‖ < 1) : Summable fun k => ∏ l ∈ Finset.range k, termFactor w l := by
  obtain ⟨b, hb, h1⟩ := qhSeries_bound h ht
  exact Summable.of_norm_bounded hb h1.self_of_nhds

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
