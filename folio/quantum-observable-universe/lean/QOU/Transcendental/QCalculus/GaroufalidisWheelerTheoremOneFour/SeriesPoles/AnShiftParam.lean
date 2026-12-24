/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SeriesContinuation.QhContAna

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `an_shiftParam`

The poles of the continued series in its argument.

Archimedean step: T3 `an_shiftParam`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι]

theorem an_shiftParam (w : SeriesParam ι) (s : ℕ) : AnalyticAt ℂ (fun w : SeriesParam ι => shiftParam w s) w := by
  obtain ⟨a1, a2, -, -⟩ := an_coord (ι := ι)
  exact (((a2 w).pow s).mul (a1 w)).prod analyticAt_snd

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
