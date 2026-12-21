import QOU.Transcendental.BraidsAndKnots.BindingScaleCandidates.BestLogScaleEqMean
import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import QOU.Core.BindingScaleCandidates

/-!
# `BindingScaleCandidates`, step 4 of 4: `bestLogScale_singleton`

Split from `QOU.Transcendental.BraidsAndKnots.BindingScaleCandidates` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 bestLogScale_singleton
-/


namespace QOU.Hecke.BindingScaleCandidates

open Finset

section BestScale

variable {ι : Type*}


/-- On a one-nuclide sample the best scale is that nuclide's own residual
`B_i / S_i`: the fitted target ranges over the residual, so it inherits the
residual's shape. -/
theorem bestLogScale_singleton (i : ι) (B S : ι → ℝ) (hB : 0 < B i) (hS : 0 < S i) :
    Real.exp (mean {i} (fun j => Real.log (B j / S j))) = B i / S i := by
  unfold mean
  simp [Ring.inverse_eq_inv', Real.exp_log (div_pos hB hS)]


end BestScale
end QOU.Hecke.BindingScaleCandidates
