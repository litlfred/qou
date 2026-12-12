import QOU.Transcendental.MassTheory.HyperbolicMetric.MonotoneOnOfHasDerivAt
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
# `HyperbolicMetric`, step 19 of 35: `hasDerivAt_concatL`

Split from `QOU.Transcendental.MassTheory.HyperbolicMetric` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_concatL
-/

set_option autoImplicit false

namespace QOU.Archimedean.HyperbolicMetric

open MeasureTheory Set
open scoped ENNReal

/-- HasDerivAt for the left branch at points where `sprof (2s) ∈ [0,1]`. -/
theorem hasDerivAt_concatL {γ : ℝ → E} {x y : E} (hγ : AdmissiblePath γ x y) {s : ℝ}
    (hs : sprof (2*s) ∈ Set.Icc (0:ℝ) 1) :
    HasDerivAt (concatL γ) (((6 * (2*s) * (1 - 2*s)) * 2) • deriv γ (sprof (2*s))) s := by
  have hin : HasDerivAt (fun t : ℝ => 2*t) 2 s := by simpa using (hasDerivAt_id s).const_mul (2:ℝ)
  have hρ := (hasDerivAt_sprof (2*s)).comp s hin
  have hγd : HasDerivAt γ (deriv γ (sprof (2*s))) (sprof (2*s)) := (hγ.diff _ hs).hasDerivAt
  exact hγd.scomp s hρ


end QOU.Archimedean.HyperbolicMetric
