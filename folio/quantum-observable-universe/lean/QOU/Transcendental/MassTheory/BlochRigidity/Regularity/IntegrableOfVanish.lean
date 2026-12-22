import QOU.Transcendental.MassTheory.BlochRigidity.Regularity.ContDiffOnIntegralKernel
import QOU.Transcendental.MassTheory.BlochRigidity.Regularity
import Mathlib.MeasureTheory.Function.Jacobian
import Mathlib.RingTheory.Complex
import Mathlib.MeasureTheory.Measure.Lebesgue.Complex
import Mathlib.Analysis.Calculus.BumpFunction.Normed
import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
import Mathlib.Analysis.Convolution
import Mathlib.Analysis.Calculus.Deriv.Inv
import QOU.MassTheory.BlochRigidity.Algebra
import QOU.Core.RegularityAlgebra

/-!
# `Regularity`, step 6 of 9: `integrable_of_vanish`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Regularity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 integrable_of_vanish
-/


open MeasureTheory Complex

namespace QOU.Archimedean.BlochRigidity


/-- A continuous-on-`Y` integrand that vanishes off a compact `Y` is integrable. -/
theorem integrable_of_vanish {F : ℂ → ℝ} {Y : Set ℂ} (hY : IsCompact Y)
    (hF : ContinuousOn F Y) (h0 : ∀ y ∉ Y, F y = 0) : Integrable F := by
  have hi : Integrable (Y.indicator F) :=
    (integrable_indicator_iff hY.measurableSet).2 (hF.integrableOn_compact hY)
  refine hi.congr (Filter.Eventually.of_forall fun y => ?_)
  by_cases hy : y ∈ Y
  · simp [Set.indicator_of_mem hy]
  · simp [Set.indicator_of_notMem hy, h0 y hy]


end QOU.Archimedean.BlochRigidity
