/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SeriesContinuation.ContSeriesSucc

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `an_coord`

Continuation of the `q`-hypergeometric series in its argument, by the `q`-difference equation.

Archimedean step: T3 `an_coord`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι]

theorem an_coord : (∀ w : SeriesParam ι, AnalyticAt ℂ (fun w : SeriesParam ι => w.1) w) ∧ (∀ w : SeriesParam ι, AnalyticAt ℂ (fun w : SeriesParam ι => w.2.2.2) w) ∧
    (∀ i, ∀ w : SeriesParam ι, AnalyticAt ℂ (fun w : SeriesParam ι => w.2.1 i) w) ∧ ∀ i, ∀ w : SeriesParam ι, AnalyticAt ℂ (fun w : SeriesParam ι => w.2.2.1 i) w :=
  ⟨fun _ => analyticAt_fst, fun _ => analyticAt_snd.comp (analyticAt_snd.comp analyticAt_snd),
    fun i _ => ((ContinuousLinearMap.proj (R := ℂ) (φ := fun _ : ι => ℂ) i).analyticAt _).comp (analyticAt_fst.comp analyticAt_snd),
    fun i _ => ((ContinuousLinearMap.proj (R := ℂ) (φ := fun _ : ι => ℂ) i).analyticAt _).comp (analyticAt_fst.comp (analyticAt_snd.comp analyticAt_snd))⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
