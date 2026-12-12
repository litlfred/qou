import QOU.Transcendental.MassTheory.HyperbolicMetric.HasDerivAtRhoR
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
# `HyperbolicMetric`, step 27 of 35: `deriv_concat_eq_L`

Split from `QOU.Transcendental.MassTheory.HyperbolicMetric` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 deriv_concat_eq_L
-/

set_option autoImplicit false

namespace QOU.Archimedean.HyperbolicMetric

open MeasureTheory Set
open scoped ENNReal

/-- `deriv (concat γ δ) = deriv (concatL γ)` on `[0, 1/2]` (both `0` at the join). -/
theorem deriv_concat_eq_L {γ δ : ℝ → E} {x y z : E}
    (hγ : AdmissiblePath γ x y) (hδ : AdmissiblePath δ y z) {t : ℝ}
    (ht : t ∈ Set.Icc (0:ℝ) (1/2)) : deriv (concat γ δ) t = deriv (concatL γ) t := by
  rcases eq_or_lt_of_le ht.2 with h | h
  · rw [h, (hasDerivAt_concat_half hγ hδ).deriv, (hasDerivAt_concatL_half hγ).deriv]
  · have hEq : concat γ δ =ᶠ[nhds t] concatL γ :=
      Filter.eventuallyEq_of_mem (isOpen_Iio.mem_nhds h)
        (fun w hw => concat_eq_L γ δ (le_of_lt hw))
    exact hEq.deriv_eq


end QOU.Archimedean.HyperbolicMetric
