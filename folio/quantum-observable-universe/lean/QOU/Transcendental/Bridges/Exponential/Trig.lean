import QOU.Core.TrigStep
import QOU.Transcendental.Bridges.Exponential.Exp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Series

/-!
# QOU.Transcendental.Bridges.Exponential.Trig — `Real.cos` and `Real.sin` name the trig cuts

Owner, 2026-12-05. This is the naming bridge for `QOU.Core.TrigStep`, in the exponential family:
cos and sin are the even and odd parts of the divided-power exponential tower. For every
rational `x`, `Real.cos x = value (trigStep 0 x)` and `Real.sin x = value (trigStep 1 x)`.
The proof compares two limits of one rational sequence: Mathlib's power series `Real.hasSum_cos`
and `Real.hasSum_sin`, and `tendsto_realise`. Only another bridge or the root imports this
file.

Archimedean step: T2 cos_eq_value

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Transcendental.Bridges.Exponential.Trig

open QOU.Core.TrigStep QOU.Core.ExpStep QOU.Core.ArchimedeanStep
open QOU.Transcendental.Realisation.CutRealisation
open QOU.Transcendental.Bridges.Exponential.Exp Filter Finset Nat

theorem stage_cast (e : ℕ) (x : ℚ) (n : ℕ) :
    ((T e n x : ℚ) : ℝ) = ∑ k ∈ range n, (-1) ^ k * (x : ℝ) ^ (2 * k + e) / ↑(2 * k + e)! := by
  rw [T]
  push_cast
  refine sum_congr rfl fun k _ => ?_
  rw [γ_eq]
  push_cast
  ring

/-- **Bridge.** `Real.cos x = value (trigStep 0 x)` for rational `x`. -/
theorem cos_eq_value (x : ℚ) : Real.cos x = value (trigStep 0 x) := by
  have h1 := (Real.hasSum_cos x).tendsto_sum_nat
  have h2 := tendsto_realise (trigStep 0 x)
  have h3 : (fun n => ((trigStep 0 x).realStage n : ℝ)) =
      fun n => ∑ k ∈ range n, (-1) ^ k * (x : ℝ) ^ (2 * k) / ↑(2 * k)! := by
    funext n; rw [trigStep_realStage, stage_cast]; rfl
  rw [h3] at h2
  exact tendsto_nhds_unique h1 h2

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
