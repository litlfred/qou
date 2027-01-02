import QOU.Transcendental.QCalculus.HadamardQuotient.CountableSupportZeroDivisor
import QOU.Transcendental.MathlibExt.ExponentOfConvergence
import QOU.Transcendental.QCalculus.CanonicalProductGrowth
import QOU.Transcendental.MathlibExt.HadamardZeroFree
import Mathlib.Analysis.Normed.Module.MultipliableUniformlyOn
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.Meromorphic.NormalForm

/-!
# `HadamardQuotient`, step 6 of 14: `countable_zeroIndex`

Split from `QOU.Transcendental.QCalculus.HadamardQuotient` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 countable_zeroIndex
-/

set_option autoImplicit false

open Filter Topology Set Function

namespace QOU.Mathlib.HadamardQuotient

open HadamardFactorization
section Enumeration
open ExponentOfConvergence (zeroDivisor zeroDivisor_nonneg divisor_ball_eq)
variable {f : ℂ → ℂ}

/-- The zero index type of an entire function is countable. -/
theorem countable_zeroIndex (hf : Differentiable ℂ f) : Countable (zeroIndex f) := by
  have hS : {x : ℂ × ℕ | x.2 < (zeroDivisor f x.1).toNat}.Countable := by
    refine ((countable_support_zeroDivisor hf).prod (countable_univ (α := ℕ))).mono ?_
    intro x hx
    simp only [mem_setOf_eq] at hx
    refine ⟨?_, mem_univ _⟩
    intro h
    simp [h] at hx
  exact hS.to_subtype

end Enumeration

end QOU.Mathlib.HadamardQuotient
