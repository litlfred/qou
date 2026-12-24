/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SeriesConvergence.SeriesOKEventually

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `ana_termFactor`

Convergence of the `q`-hypergeometric series.

Archimedean step: T3 `ana_termFactor`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι]

theorem ana_termFactor {w : SeriesParam ι} (h : SeriesOK w) (l : ℕ) : MultiAnalytic (fun w : SeriesParam ι => termFactor w l) w := by
  have h1 : AnalyticAt ℂ (fun w : SeriesParam ι => w.1) w := analyticAt_fst
  have hq : AnalyticAt ℂ (fun w : SeriesParam ι => w.2.2.2) w := analyticAt_snd.comp (analyticAt_snd.comp analyticAt_snd)
  have ha : ∀ i, AnalyticAt ℂ (fun w : SeriesParam ι => w.2.1 i) w := fun i =>
    ((ContinuousLinearMap.proj (R := ℂ) (φ := fun _ : ι => ℂ) i).analyticAt _).comp (analyticAt_fst.comp analyticAt_snd)
  have hb : ∀ i, AnalyticAt ℂ (fun w : SeriesParam ι => w.2.2.1 i) w := fun i =>
    ((ContinuousLinearMap.proj (R := ℂ) (φ := fun _ : ι => ℂ) i).analyticAt _).comp (analyticAt_fst.comp (analyticAt_snd.comp analyticAt_snd))
  refine MultiAnalytic.of_analyticAt (h1.mul (Finset.analyticAt_fun_prod _ fun i _ => ?_))
  exact (analyticAt_const.sub ((ha i).mul (hq.pow l))).div (analyticAt_const.sub ((hb i).mul (hq.pow l))) (sub_ne_zero.2 (h.2.2 i l).symm)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
