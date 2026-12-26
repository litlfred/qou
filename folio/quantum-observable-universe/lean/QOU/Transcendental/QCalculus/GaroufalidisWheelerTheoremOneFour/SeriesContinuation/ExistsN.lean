/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SeriesContinuation.StepsEnough

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `exists_N`

Continuation of the `q`-hypergeometric series in its argument, by the `q`-difference equation.

Archimedean step: T3 `exists_N`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι]

theorem exists_N {w : SeriesParam ι} (h : SeriesOK w) : ∃ N : ℕ, ‖w.1‖ * ‖w.2.2.2‖ ^ N < 1 := ⟨_, steps_enough h⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
