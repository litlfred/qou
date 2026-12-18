import QOU.Transcendental.MassTheory.HyperbolicMetric.DHGeLogHeight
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
# `HyperbolicMetric`, step 35 of 35: `dH_eq_zero_height`

Split from `QOU.Transcendental.MassTheory.HyperbolicMetric` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 dH_eq_zero_height
-/

set_option autoImplicit false

namespace QOU.Archimedean.HyperbolicMetric

open MeasureTheory Set
open scoped ENNReal

/-- **Height-coordinate separation** (unconditional): `dH x y = 0` forces the
heights to agree, `y₂ = x₂`.  The vertical half of the full separation axiom. -/
theorem dH_eq_zero_height {x y : E} (hx : x ∈ upperH) (hy : y ∈ upperH)
    (h : dH x y = 0) : (y) 2 = (x) 2 := by
  have hle := dH_ge_logHeight x y
  rw [h, nonpos_iff_eq_zero, ENNReal.ofReal_eq_zero] at hle
  have hd : Real.log ((y) 2) - Real.log ((x) 2) = 0 := abs_nonpos_iff.mp hle
  have hlog : Real.log ((y) 2) = Real.log ((x) 2) := by linarith
  calc (y) 2 = Real.exp (Real.log ((y) 2)) := (Real.exp_log hy).symm
    _ = Real.exp (Real.log ((x) 2)) := by rw [hlog]
    _ = (x) 2 := Real.exp_log hx


end QOU.Archimedean.HyperbolicMetric
