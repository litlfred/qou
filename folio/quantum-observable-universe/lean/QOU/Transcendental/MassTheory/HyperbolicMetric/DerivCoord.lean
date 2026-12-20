import QOU.Transcendental.MassTheory.HyperbolicMetric.CoordCLMApply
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
# `HyperbolicMetric`, step 32 of 35: `deriv_coord`

Split from `QOU.Transcendental.MassTheory.HyperbolicMetric` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 deriv_coord
-/

set_option autoImplicit false

namespace QOU.Archimedean.HyperbolicMetric

open MeasureTheory Set
open scoped ENNReal

/-- Component derivative: `d/dt (γ t) i = (deriv γ t) i`. -/
theorem deriv_coord {γ : ℝ → E} {t : ℝ} (hγ : DifferentiableAt ℝ γ t) (i : Fin 3) :
    HasDerivAt (fun s => (γ s) i) ((deriv γ t) i) t := by
  have h := hγ.hasDerivAt
  have := (coordCLM i).hasFDerivAt.comp_hasDerivAt t h
  simpa [coordCLM_apply] using this


end QOU.Archimedean.HyperbolicMetric
