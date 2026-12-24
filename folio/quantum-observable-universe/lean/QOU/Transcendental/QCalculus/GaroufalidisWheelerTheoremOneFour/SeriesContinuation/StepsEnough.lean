/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SeriesContinuation.ContSeriesEq

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `steps_enough`

Continuation of the `q`-hypergeometric series in its argument, by the `q`-difference equation.

Archimedean step: T3 `steps_enough`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι]

/-- the meromorphic continuation of the series: after `⌈‖t‖/(1 - ‖q‖)⌉` steps of the difference equation the argument is in the unit disc -/
noncomputable def qhCont (w : SeriesParam ι) : ℂ := if ‖w.1‖ < 1 then qhSeries w else contSeries ⌈‖w.1‖ / (1 - ‖w.2.2.2‖)⌉₊ w

/-- The number of steps is large enough. -/
theorem steps_enough {w : SeriesParam ι} (h : SeriesOK w) : ‖w.1‖ * ‖w.2.2.2‖ ^ ⌈‖w.1‖ / (1 - ‖w.2.2.2‖)⌉₊ < 1 :=
  mul_pow_lt_one (norm_nonneg _) h.2.1.le ((div_le_iff₀ (by linarith [h.2.1])).1 (Nat.le_ceil _))

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
