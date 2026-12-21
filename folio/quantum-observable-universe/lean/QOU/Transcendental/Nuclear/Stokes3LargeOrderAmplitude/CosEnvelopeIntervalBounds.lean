import QOU.Transcendental.Nuclear.Stokes3LargeOrderAmplitude.ActionRecipTendsto
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Topology.Algebra.Order.Field
import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.Tactic

/-!
# `Stokes3LargeOrderAmplitude`, step 5 of 5: `cos_envelope_interval_bounds`

Split from `QOU.Transcendental.Nuclear.Stokes3LargeOrderAmplitude` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cos_envelope_interval_bounds
-/


namespace QOU.QBeta.Stokes3LargeOrderAmplitude

open Filter Topology


/-- Two-sided interval bound `-A_amp ≤ A_amp * Real.cos (θ n) ∧ A_amp * Real.cos (θ n) ≤ A_amp`
for a conjugate-pair oscillation term with `0 ≤ A_amp`. -/
theorem cos_envelope_interval_bounds (A_amp : ℝ) (hA : 0 ≤ A_amp) (θ : ℕ → ℝ) (n : ℕ) :
    -A_amp ≤ A_amp * Real.cos (θ n) ∧ A_amp * Real.cos (θ n) ≤ A_amp :=
  abs_le.mp (cos_envelope A_amp hA θ n)


end QOU.QBeta.Stokes3LargeOrderAmplitude
