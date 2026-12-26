/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SeriesConvergence.QhSeriesBound

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `qhSeries_ana`

Convergence of the `q`-hypergeometric series.

Archimedean step: T3 `qhSeries_ana`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι]

theorem qhSeries_ana {w : SeriesParam ι} (h : SeriesOK w) (ht : ‖w.1‖ < 1) : MultiAnalytic qhSeries w := by
  obtain ⟨b, hb, h1⟩ := qhSeries_bound h ht
  refine MultiAnalytic.tsum ?_ h1 hb
  filter_upwards [h.eventually] with w' h' n
  exact (MultiAnalytic.prod _ fun l _ => ana_termFactor h' l).an0

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
