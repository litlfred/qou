/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.LevelsAndLines
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SeriesConvergence.ProdPolyAna

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `shiftParam_ok`

Continuation of the `q`-hypergeometric series in its argument, by the `q`-difference equation.

Archimedean step: T3 `shiftParam_ok`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι]

theorem shiftParam_ok {w : SeriesParam ι} (h : SeriesOK w) (s : ℕ) : SeriesOK (shiftParam w s) := h

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
