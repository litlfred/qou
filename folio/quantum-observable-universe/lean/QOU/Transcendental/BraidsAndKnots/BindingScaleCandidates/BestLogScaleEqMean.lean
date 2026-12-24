import QOU.Transcendental.BraidsAndKnots.BindingScaleCandidates.NegLogFPPAddNegLogFNN
import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import QOU.Core.BindingScaleCandidates

/-!
# `BindingScaleCandidates`, step 3 of 4: `bestLogScale_eq_mean`

Split from `QOU.Transcendental.BraidsAndKnots.BindingScaleCandidates` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 bestLogScale_eq_mean
-/


namespace QOU.Hecke.BindingScaleCandidates

open Finset

section BestScale

variable {ι : Type*}


/-- The best log-scale is the sample geometric mean of `B_i/S_i`:
`logResidual` at `E* = exp(mean ln(B_i/S_i))` is at most its value at any
`E > 0`. This is exactly the `_geo` the probe uses, so `11.119 MeV` is
`exp(mean ln(B_i/S_i))` over the 2548 measured nuclides and nothing else.
The sum-of-squares algebra is `QOU.Core.BindingScaleCandidates.mean_minimises_of_card_mul`. -/
theorem bestLogScale_eq_mean (s : Finset ι) (hs : s.Nonempty) (B S : ι → ℝ)
    (hB : ∀ i ∈ s, 0 < B i) (hS : ∀ i ∈ s, 0 < S i) (E : ℝ) (hE : 0 < E) :
    logResidual s B S (Real.exp (mean s (fun i => Real.log (B i / S i))))
      ≤ logResidual s B S E := by
  unfold logResidual
  have rw1 : ∀ E' : ℝ, 0 < E' → ∀ i ∈ s,
      (Real.log (B i) - Real.log (E' * S i)) ^ 2
        = (Real.log (B i / S i) - Real.log E') ^ 2 := by
    intro E' hE' i hi
    rw [Real.log_mul hE'.ne' (hS i hi).ne', Real.log_div (hB i hi).ne' (hS i hi).ne']
    ring
  rw [Finset.sum_congr rfl (rw1 E hE),
    Finset.sum_congr rfl (rw1 _ (Real.exp_pos _)), Real.log_exp]
  have hn : IsUnit (s.card : ℝ) :=
    isUnit_iff_ne_zero.mpr (by exact_mod_cast (Finset.card_pos.mpr hs).ne')
  exact mean_minimises s hn _ _


end BestScale
end QOU.Hecke.BindingScaleCandidates
