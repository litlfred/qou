import QOU.Transcendental.MassTheory.HyperbolicMetric.PathLenHReparamSegment
import Mathlib.MeasureTheory.Integral.Lebesgue.Basic
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Function.JacobianOneDim
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.FDeriv.Measurable
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.MeanValue

/-!
# `HyperbolicMetric`, step 18 of 35: `monotoneOn_of_hasDerivAt`

Split from `QOU.Transcendental.MassTheory.HyperbolicMetric` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 monotoneOn_of_hasDerivAt
-/

set_option autoImplicit false

namespace QOU.Archimedean.HyperbolicMetric

open MeasureTheory Set
open scoped ENNReal

/-- `MonotoneOn` on `Icc a b` from a nonnegative pointwise derivative. -/
theorem monotoneOn_of_hasDerivAt {a b : ℝ} {ρ ρ' : ℝ → ℝ}
    (hρd : ∀ t ∈ Set.Icc a b, HasDerivAt ρ (ρ' t) t)
    (hρnn : ∀ t ∈ Set.Icc a b, 0 ≤ ρ' t) : MonotoneOn ρ (Set.Icc a b) := by
  apply monotoneOn_of_deriv_nonneg (convex_Icc a b)
  · exact fun t ht => ((hρd t ht).differentiableAt.continuousAt).continuousWithinAt
  · intro t ht
    exact (hρd t (interior_subset ht)).differentiableAt.differentiableWithinAt
  · intro t ht
    have hmem := interior_subset ht
    rw [(hρd t hmem).deriv]; exact hρnn t hmem



end QOU.Archimedean.HyperbolicMetric
