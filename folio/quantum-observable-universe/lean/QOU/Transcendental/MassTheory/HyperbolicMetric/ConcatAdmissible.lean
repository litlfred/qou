import QOU.Transcendental.MassTheory.HyperbolicMetric.HasDerivAtConcatHalf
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
# `HyperbolicMetric`, step 24 of 35: `concat_admissible`

Split from `QOU.Transcendental.MassTheory.HyperbolicMetric` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 concat_admissible
-/

set_option autoImplicit false

namespace QOU.Archimedean.HyperbolicMetric

open MeasureTheory Set
open scoped ENNReal

/-- **The concatenation is admissible** from `x` to `z`. -/
theorem concat_admissible {γ δ : ℝ → E} {x y z : E}
    (hγ : AdmissiblePath γ x y) (hδ : AdmissiblePath δ y z) :
    AdmissiblePath (concat γ δ) x z where
  source := by
    rw [concat_eq_L γ δ (by norm_num)]
    show γ (sprof (2*0)) = x
    rw [show (2:ℝ)*0 = 0 by ring, sprof_zero, hγ.source]
  target := by
    rw [concat_eq_R γ δ (by norm_num)]
    show δ (sprof (2*1 - 1)) = z
    rw [show (2:ℝ)*1 - 1 = 1 by ring, sprof_one, hδ.target]
  mem := by
    intro t ht
    rcases le_or_gt t (1/2) with h | h
    · rw [concat_eq_L γ δ h]
      have h2t : (2*t) ∈ Set.Icc (0:ℝ) 1 := ⟨by linarith [ht.1], by linarith⟩
      exact hγ.mem _ (sprof_mem h2t)
    · rw [concat_eq_R γ δ (by linarith)]
      have h2t : (2*t - 1) ∈ Set.Icc (0:ℝ) 1 := ⟨by linarith, by linarith [ht.2]⟩
      exact hδ.mem _ (sprof_mem h2t)
  diff := by
    intro t ht
    rcases lt_trichotomy t (1/2) with h | h | h
    · -- t < 1/2 : agrees with concatL near t
      have hEq : concat γ δ =ᶠ[nhds t] concatL γ :=
        Filter.eventuallyEq_of_mem (isOpen_Iio.mem_nhds h)
          (fun y hy => concat_eq_L γ δ (le_of_lt hy))
      have h2t : sprof (2*t) ∈ Set.Icc (0:ℝ) 1 :=
        sprof_mem ⟨by linarith [ht.1], by linarith⟩
      exact (hEq.differentiableAt_iff).mpr (hasDerivAt_concatL hγ h2t).differentiableAt
    · subst h; exact (hasDerivAt_concat_half hγ hδ).differentiableAt
    · -- t > 1/2 : agrees with concatR near t
      have hEq : concat γ δ =ᶠ[nhds t] concatR δ :=
        Filter.eventuallyEq_of_mem (isOpen_Ioi.mem_nhds h)
          (fun y hy => concat_eq_R γ δ (by simp only [Set.mem_Ioi] at hy; linarith))
      have h2t : sprof (2*t - 1) ∈ Set.Icc (0:ℝ) 1 :=
        sprof_mem ⟨by linarith, by linarith [ht.2]⟩
      exact (hEq.differentiableAt_iff).mpr (hasDerivAt_concatR hδ h2t).differentiableAt



end QOU.Archimedean.HyperbolicMetric
