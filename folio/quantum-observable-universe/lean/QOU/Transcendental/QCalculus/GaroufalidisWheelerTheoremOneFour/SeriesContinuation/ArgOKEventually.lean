/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SeriesContinuation.QhContEqContSeries

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `ArgOK.eventually`

Continuation of the `q`-hypergeometric series in its argument, by the `q`-difference equation.

Archimedean step: T3 `ArgOK.eventually`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι]

theorem ArgOK.eventually {w : SeriesParam ι} (h : SeriesOK w) (h' : ArgOK w) : ∀ᶠ w' in 𝓝 w, ArgOK w' := by
  have h2 : SeriesOK (ι := Unit) (0, 0, fun _ => w.1, w.2.2.2) := ⟨h.1, h.2.1, fun _ => h'⟩
  have hc : ContinuousAt (fun w : SeriesParam ι => ((0, 0, fun _ => w.1, w.2.2.2) : SeriesParam Unit)) w := by fun_prop
  exact (hc.eventually h2.eventually).mono fun w' h3 => h3.2.2 ()

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
