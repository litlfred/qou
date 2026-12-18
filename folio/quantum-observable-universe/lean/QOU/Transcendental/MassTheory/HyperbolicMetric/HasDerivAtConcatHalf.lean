import QOU.Transcendental.MassTheory.HyperbolicMetric.HasDerivAtConcatRHalf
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
# `HyperbolicMetric`, step 23 of 35: `hasDerivAt_concat_half`

Split from `QOU.Transcendental.MassTheory.HyperbolicMetric` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_concat_half
-/

set_option autoImplicit false

namespace QOU.Archimedean.HyperbolicMetric

open MeasureTheory Set
open scoped ENNReal

/-- **The concatenation is differentiable at the join `1/2`** (both one-sided
derivatives vanish). -/
theorem hasDerivAt_concat_half {γ δ : ℝ → E} {x y z : E}
    (hγ : AdmissiblePath γ x y) (hδ : AdmissiblePath δ y z) :
    HasDerivAt (concat γ δ) 0 (1/2) := by
  have hmatch : γ 1 = δ 0 := by rw [hγ.target, hδ.source]
  have hIic : HasDerivWithinAt (concat γ δ) 0 (Set.Iic (1/2)) (1/2) :=
    (hasDerivAt_concatL_half hγ).hasDerivWithinAt.congr
      (fun z hz => concat_eq_L γ δ hz) (concat_eq_L γ δ (le_refl _))
  have hIci : HasDerivWithinAt (concat γ δ) 0 (Set.Ici (1/2)) (1/2) :=
    (hasDerivAt_concatR_half hδ).hasDerivWithinAt.congr
      (fun z hz => concat_eq_R_ge γ δ hmatch hz)
      (concat_eq_R_ge γ δ hmatch (le_refl _))
  have := hIic.union hIci
  rw [Set.Iic_union_Ici, hasDerivWithinAt_univ] at this
  exact this


end QOU.Archimedean.HyperbolicMetric
