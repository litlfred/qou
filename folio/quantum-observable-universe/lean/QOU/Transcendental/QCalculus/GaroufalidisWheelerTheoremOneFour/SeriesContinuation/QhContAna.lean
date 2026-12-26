/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SeriesContinuation.ArgOKEventually

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `qhCont_ana`

Continuation of the `q`-hypergeometric series in its argument, by the `q`-difference equation.

Archimedean step: T3 `qhCont_ana`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι]

theorem qhCont_ana {w : SeriesParam ι} (h : SeriesOK w) (h' : ArgOK w) : MultiAnalytic qhCont w := by
  obtain ⟨N, hN⟩ := exists_N h
  refine (contSeries_ana N h h' hN).congr ?_
  have : ContinuousAt (fun w : SeriesParam ι => ‖w.1‖ * ‖w.2.2.2‖ ^ N) w := by fun_prop
  filter_upwards [h.eventually, h'.eventually h, this.eventually (gt_mem_nhds hN)] with w' h1 h2 h3 using qhCont_eq_contSeries h1 h2 h3

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
