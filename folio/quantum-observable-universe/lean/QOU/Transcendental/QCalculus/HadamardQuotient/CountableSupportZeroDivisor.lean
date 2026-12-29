import QOU.Transcendental.QCalculus.HadamardQuotient.DifferentiableCanonicalProduct
import QOU.Transcendental.MathlibExt.ExponentOfConvergence
import QOU.Transcendental.QCalculus.CanonicalProductGrowth
import QOU.Transcendental.MathlibExt.HadamardZeroFree
import Mathlib.Analysis.Normed.Module.MultipliableUniformlyOn
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.Meromorphic.NormalForm

/-!
# `HadamardQuotient`, step 5 of 14: `countable_support_zeroDivisor`

Split from `QOU.Transcendental.QCalculus.HadamardQuotient` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 countable_support_zeroDivisor
-/

set_option autoImplicit false

open Filter Topology Set Function

namespace QOU.Mathlib.HadamardQuotient

open HadamardFactorization
section Enumeration
open ExponentOfConvergence (zeroDivisor zeroDivisor_nonneg divisor_ball_eq)
variable {f : ℂ → ℂ}

/-- The support of the zero divisor of an entire function is countable. -/
theorem countable_support_zeroDivisor (hf : Differentiable ℂ f) :
    (Function.support (zeroDivisor f)).Countable := by
  have hsub : Function.support (zeroDivisor f) ⊆
      ⋃ n : ℕ, Function.support (MeromorphicOn.divisor f (Metric.closedBall (0 : ℂ) n)) := by
    intro u hu
    refine mem_iUnion.mpr ⟨⌈‖u‖⌉₊, ?_⟩
    have hmem : u ∈ Metric.closedBall (0 : ℂ) (⌈‖u‖⌉₊ : ℕ) := by
      simpa using Nat.le_ceil ‖u‖
    rw [Function.mem_support, divisor_ball_eq hf hmem]
    exact hu
  refine Countable.mono hsub (countable_iUnion fun n => ?_)
  exact ((MeromorphicOn.divisor f (Metric.closedBall (0 : ℂ) n)).finiteSupport
    (isCompact_closedBall 0 _)).countable

end Enumeration

end QOU.Mathlib.HadamardQuotient
