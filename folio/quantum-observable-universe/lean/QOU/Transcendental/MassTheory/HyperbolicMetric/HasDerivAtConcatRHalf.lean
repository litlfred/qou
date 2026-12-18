import QOU.Transcendental.MassTheory.HyperbolicMetric.HasDerivAtConcatLHalf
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
# `HyperbolicMetric`, step 22 of 35: `hasDerivAt_concatR_half`

Split from `QOU.Transcendental.MassTheory.HyperbolicMetric` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_concatR_half
-/

set_option autoImplicit false

namespace QOU.Archimedean.HyperbolicMetric

open MeasureTheory Set
open scoped ENNReal

/-- The right branch has zero derivative at the join `s = 1/2`. -/
theorem hasDerivAt_concatR_half {δ : ℝ → E} {y z : E} (hδ : AdmissiblePath δ y z) :
    HasDerivAt (concatR δ) 0 (1/2) := by
  have hs : sprof (2*(1/2) - 1) ∈ Set.Icc (0:ℝ) 1 := by
    have : (2:ℝ)*(1/2) - 1 = 0 := by ring
    rw [this]; exact sprof_mem (by norm_num)
  have h := hasDerivAt_concatR hδ hs
  have hz : ((6 * (2*(1/2:ℝ)-1) * (1 - (2*(1/2)-1))) * 2) = 0 := by ring
  rw [hz, zero_smul] at h; exact h



end QOU.Archimedean.HyperbolicMetric
