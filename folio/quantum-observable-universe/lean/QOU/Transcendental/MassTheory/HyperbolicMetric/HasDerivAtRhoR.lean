import QOU.Transcendental.MassTheory.HyperbolicMetric.HasDerivAtRhoL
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
# `HyperbolicMetric`, step 26 of 35: `hasDerivAt_rhoR`

Split from `QOU.Transcendental.MassTheory.HyperbolicMetric` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_rhoR
-/

set_option autoImplicit false

namespace QOU.Archimedean.HyperbolicMetric

open MeasureTheory Set
open scoped ENNReal

theorem hasDerivAt_rhoR (t : ℝ) :
    HasDerivAt (fun s => sprof (2*s - 1)) ((6 * (2*t-1) * (1 - (2*t-1))) * 2) t := by
  have hin : HasDerivAt (fun s : ℝ => 2*s - 1) 2 t := by
    simpa using ((hasDerivAt_id t).const_mul (2:ℝ)).sub_const 1
  exact (hasDerivAt_sprof (2*t - 1)).comp t hin


end QOU.Archimedean.HyperbolicMetric
