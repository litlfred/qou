import QOU.Transcendental.MassTheory.MarginalRatioExtensivity
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QOU.Core.MarginalRatioExtensivity

/-!
# `MarginalRatioExtensivity`, step 2 of 2: `logRatio_independent_of_growth`

Split from `QOU.Transcendental.MassTheory.MarginalRatioExtensivity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 logRatio_independent_of_growth
-/


namespace QOU.MassTheory.MarginalRatio

open Finset


/-- **The mechanism.** The log-ratio is independent of the free-trace growth
`g`: it cancels between numerator and denominator. The difference channel of §6
cannot cancel it, which is exactly why that one is never extensive and this one
always is. -/
theorem logRatio_independent_of_growth {g₁ g₂ f : ℝ}
    (hg₁ : 0 < g₁) (hg₂ : 0 < g₂) (hf : 0 < f) (b : ℕ) :
    Real.log (g₁ ^ (b + 1) / (g₁ ^ (b + 1) * f ^ b))
      = Real.log (g₂ ^ (b + 1) / (g₂ ^ (b + 1) * f ^ b)) := by
  rw [logRatio_linear_in_bonds hg₁ hf b, logRatio_linear_in_bonds hg₂ hf b]


end QOU.MassTheory.MarginalRatio
