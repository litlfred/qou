import QOU.Transcendental.MassTheory.HyperbolicMetric.DHEq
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
# `HyperbolicMetric`, step 16 of 35: `hasDerivAt_sprof`

Split from `QOU.Transcendental.MassTheory.HyperbolicMetric` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_sprof
-/

set_option autoImplicit false

namespace QOU.Archimedean.HyperbolicMetric

open MeasureTheory Set
open scoped ENNReal

theorem hasDerivAt_sprof (t : ℝ) : HasDerivAt sprof (6 * t * (1 - t)) t := by
  unfold sprof
  have p2 : HasDerivAt (fun t : ℝ => t ^ 2) (2 * t) t := by simpa using hasDerivAt_pow 2 t
  have p3 : HasDerivAt (fun t : ℝ => t ^ 3) (3 * t ^ 2) t := by simpa using hasDerivAt_pow 3 t
  have h1 : HasDerivAt (fun t : ℝ => 3 * t ^ 2) (3 * (2 * t)) t := p2.const_mul (3:ℝ)
  have h2 : HasDerivAt (fun t : ℝ => 2 * t ^ 3) (2 * (3 * t ^ 2)) t := p3.const_mul (2:ℝ)
  have := h1.sub h2
  convert this using 1; ring


end QOU.Archimedean.HyperbolicMetric
