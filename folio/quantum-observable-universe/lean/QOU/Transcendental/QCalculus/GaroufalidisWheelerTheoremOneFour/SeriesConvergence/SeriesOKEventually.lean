/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SeriesConvergence.UnifGap

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `SeriesOK.eventually`

Convergence of the `q`-hypergeometric series.

Archimedean step: T3 `SeriesOK.eventually`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι]

theorem SeriesOK.eventually {w : SeriesParam ι} (h : SeriesOK w) : ∀ᶠ w' in 𝓝 w, SeriesOK w' := by
  obtain ⟨ε, hε, h1⟩ := unif_gap h
  have e1 : ContinuousAt (fun w' : SeriesParam ι => w'.2.2.2) w := by fun_prop
  filter_upwards [h1, e1.eventually_ne h.1, e1.norm.eventually (gt_mem_nhds h.2.1)] with w' h2 h3 h4
  exact ⟨h3, h4, fun i l h5 => by have := h2 i l; rw [h5, sub_self, norm_zero] at this; linarith⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
