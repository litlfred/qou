/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SeriesDuality.GenericParamGw

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `qhSeries_norm_summable`

Duality of the `q`-hypergeometric series and the dual series.

Archimedean step: T3 `qhSeries_norm_summable`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι]

variable {a b : ι → ℂ} {q : ℂ}

/-- the sum over the nodes of products of a series and a dual series -/
noncomputable def nodeSum [DecidableEq ι] (a b : ι → ℂ) (q : ℂ) (m : ℕ) (t : ℂ) : ℂ :=
  ∑ j, nodeWeight b j * (q / b j) ^ m * (qhCont (nodeParam a b q j (q ^ m * t)) * qhCont (dualNodeParam a b q j t))

theorem qhSeries_norm_summable {w : SeriesParam ι} (h : SeriesOK w) (ht : ‖w.1‖ < 1) : Summable fun k => ‖∏ l ∈ Finset.range k, termFactor w l‖ := by
  obtain ⟨b, hb, h1⟩ := qhSeries_bound h ht
  exact Summable.of_nonneg_of_le (fun _ => norm_nonneg _) h1.self_of_nhds hb

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
