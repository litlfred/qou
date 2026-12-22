import QOU.Transcendental.Bridges.Exponential.Trig
import QOU.Core.TrigStep
import QOU.Transcendental.Bridges.Exponential.Exp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Series

/-!
# `Trig`, step 2 of 2: `sin_eq_value`

Split from `QOU.Transcendental.Bridges.Exponential.Trig` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 sin_eq_value
-/


namespace QOU.Transcendental.Bridges.Exponential.Trig

open QOU.Core.TrigStep QOU.Core.ExpStep QOU.Core.ArchimedeanStep
open QOU.Transcendental.Realisation.CutRealisation
open QOU.Transcendental.Bridges.Exponential.Exp Filter Finset Nat


/-- **Bridge.** `Real.sin x = value (trigStep 1 x)` for rational `x`. -/
theorem sin_eq_value (x : ℚ) : Real.sin x = value (trigStep 1 x) := by
  have h1 := (Real.hasSum_sin x).tendsto_sum_nat
  have h2 := tendsto_realise (trigStep 1 x)
  have h3 : (fun n => ((trigStep 1 x).realStage n : ℝ)) =
      fun n => ∑ k ∈ range n, (-1) ^ k * (x : ℝ) ^ (2 * k + 1) / ↑(2 * k + 1)! := by
    funext n; rw [trigStep_realStage, stage_cast]
  rw [h3] at h2
  exact tendsto_nhds_unique h1 h2


end QOU.Transcendental.Bridges.Exponential.Trig
