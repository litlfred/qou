import QOU.Transcendental.MassTheory.HyperbolicMetric.DerivConcatEqL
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
# `HyperbolicMetric`, step 28 of 35: `deriv_concat_eq_R`

Split from `QOU.Transcendental.MassTheory.HyperbolicMetric` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 deriv_concat_eq_R
-/

set_option autoImplicit false

namespace QOU.Archimedean.HyperbolicMetric

open MeasureTheory Set
open scoped ENNReal

/-- `deriv (concat γ δ) = deriv (concatR δ)` on `(1/2, 1]`. -/
theorem deriv_concat_eq_R {γ δ : ℝ → E} {t : ℝ} (ht : 1/2 < t) :
    deriv (concat γ δ) t = deriv (concatR δ) t := by
  have hEq : concat γ δ =ᶠ[nhds t] concatR δ :=
    Filter.eventuallyEq_of_mem (isOpen_Ioi.mem_nhds ht)
      (fun w hw => concat_eq_R γ δ (by simp only [Set.mem_Ioi] at hw; linarith))
  exact hEq.deriv_eq


end QOU.Archimedean.HyperbolicMetric
