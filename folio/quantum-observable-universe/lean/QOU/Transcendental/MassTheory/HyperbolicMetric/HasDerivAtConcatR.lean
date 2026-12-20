import QOU.Transcendental.MassTheory.HyperbolicMetric.HasDerivAtConcatL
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
# `HyperbolicMetric`, step 20 of 35: `hasDerivAt_concatR`

Split from `QOU.Transcendental.MassTheory.HyperbolicMetric` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_concatR
-/

set_option autoImplicit false

namespace QOU.Archimedean.HyperbolicMetric

open MeasureTheory Set
open scoped ENNReal

/-- HasDerivAt for the right branch at points where `sprof (2s-1) ∈ [0,1]`. -/
theorem hasDerivAt_concatR {δ : ℝ → E} {y z : E} (hδ : AdmissiblePath δ y z) {s : ℝ}
    (hs : sprof (2*s - 1) ∈ Set.Icc (0:ℝ) 1) :
    HasDerivAt (concatR δ) (((6 * (2*s-1) * (1 - (2*s-1))) * 2) • deriv δ (sprof (2*s-1))) s := by
  have hin : HasDerivAt (fun t : ℝ => 2*t - 1) 2 s := by
    simpa using ((hasDerivAt_id s).const_mul (2:ℝ)).sub_const 1
  have hρ := (hasDerivAt_sprof (2*s - 1)).comp s hin
  have hδd : HasDerivAt δ (deriv δ (sprof (2*s-1))) (sprof (2*s-1)) := (hδ.diff _ hs).hasDerivAt
  exact hδd.scomp s hρ


end QOU.Archimedean.HyperbolicMetric
