import QOU.Transcendental.MassTheory.HyperbolicMetric.PathLenHGeLogHeight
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
# `HyperbolicMetric`, step 34 of 35: `dH_ge_logHeight`

Split from `QOU.Transcendental.MassTheory.HyperbolicMetric` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 dH_ge_logHeight
-/

set_option autoImplicit false

namespace QOU.Archimedean.HyperbolicMetric

open MeasureTheory Set
open scoped ENNReal

/-- **`dH` dominates the vertical log-drop** — `ofReal |log(y₂/x₂)| ≤ dH x y`. -/
theorem dH_ge_logHeight (x y : E) :
    ENNReal.ofReal |Real.log ((y) 2) - Real.log ((x) 2)| ≤ dH x y :=
  le_iInf₂ (fun _ hγ => pathLenH_ge_logHeight hγ)


end QOU.Archimedean.HyperbolicMetric
