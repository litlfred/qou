import QOU.Transcendental.MassTheory.HyperbolicMetric.DerivConcatEqR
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
# `HyperbolicMetric`, step 29 of 35: `pathLenH_concat`

Split from `QOU.Transcendental.MassTheory.HyperbolicMetric` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 pathLenH_concat
-/

set_option autoImplicit false

namespace QOU.Archimedean.HyperbolicMetric

open MeasureTheory Set
open scoped ENNReal

/-- **Length additivity of the concatenation.** -/
theorem pathLenH_concat {γ δ : ℝ → E} {x y z : E}
    (hγ : AdmissiblePath γ x y) (hδ : AdmissiblePath δ y z) :
    pathLenH (concat γ δ) 0 1 = pathLenH γ 0 1 + pathLenH δ 0 1 := by
  have hsplit : Set.Icc (0:ℝ) 1 = Set.Icc 0 (1/2) ∪ Set.Ioc (1/2) 1 :=
    (Set.Icc_union_Ioc_eq_Icc (by norm_num) (by norm_num)).symm
  have hdisj : Disjoint (Set.Icc (0:ℝ) (1/2)) (Set.Ioc (1/2) 1) := by
    rw [Set.disjoint_left]; rintro a ha hb; exact absurd ha.2 (not_le.mpr hb.1)
  -- left segment reparam
  have hLeft : ∫⁻ t in Set.Icc (0:ℝ) (1/2),
      ENNReal.ofReal (‖deriv (concatL γ) t‖ / (concatL γ t) 2) = pathLenH γ 0 1 := by
    have := pathLenH_reparam_segment hγ (a := 0) (b := 1/2) (by norm_num)
      (ρ := fun s => sprof (2*s)) (ρ' := fun t => (6 * (2*t) * (1 - 2*t)) * 2)
      (fun t _ => hasDerivAt_rhoL t)
      (fun t ht => by
        have : 0 ≤ 1 - 2*t := by linarith [ht.2]
        have : (0:ℝ) ≤ 2*t := by linarith [ht.1]
        positivity)
      (fun t ht => sprof_mem ⟨by linarith [ht.1], by linarith [ht.2]⟩)
      (monotoneOn_of_hasDerivAt (fun t _ => hasDerivAt_rhoL t)
        (fun t ht => by
          have h1 : 0 ≤ 1 - 2*t := by linarith [ht.2]
          have h2 : (0:ℝ) ≤ 2*t := by linarith [ht.1]
          positivity))
      (by simp only []; rw [show (2:ℝ)*0 = 0 by ring, sprof_zero])
      (by simp only []; rw [show (2:ℝ)*(1/2) = 1 by norm_num, sprof_one])
    simpa only [concatL] using this
  -- right segment reparam
  have hRightIcc : ∫⁻ t in Set.Icc (1/2:ℝ) 1,
      ENNReal.ofReal (‖deriv (concatR δ) t‖ / (concatR δ t) 2) = pathLenH δ 0 1 := by
    have := pathLenH_reparam_segment hδ (a := 1/2) (b := 1) (by norm_num)
      (ρ := fun s => sprof (2*s - 1)) (ρ' := fun t => (6 * (2*t-1) * (1 - (2*t-1))) * 2)
      (fun t _ => hasDerivAt_rhoR t)
      (fun t ht => by
        have h1 : 0 ≤ 1 - (2*t-1) := by linarith [ht.2]
        have h2 : (0:ℝ) ≤ 2*t-1 := by linarith [ht.1]
        positivity)
      (fun t ht => sprof_mem ⟨by linarith [ht.1], by linarith [ht.2]⟩)
      (monotoneOn_of_hasDerivAt (fun t _ => hasDerivAt_rhoR t)
        (fun t ht => by
          have h1 : 0 ≤ 1 - (2*t-1) := by linarith [ht.2]
          have h2 : (0:ℝ) ≤ 2*t-1 := by linarith [ht.1]
          positivity))
      (by simp only []; rw [show (2:ℝ)*(1/2) - 1 = 0 by norm_num, sprof_zero])
      (by simp only []; rw [show (2:ℝ)*1 - 1 = 1 by norm_num, sprof_one])
    simpa only [concatR] using this
  -- assemble
  rw [pathLenH, hsplit, lintegral_union measurableSet_Ioc hdisj]
  congr 1
  · -- left piece
    rw [← hLeft]
    refine setLIntegral_congr_fun measurableSet_Icc (fun t ht => ?_)
    rw [deriv_concat_eq_L hγ hδ ht, concat_eq_L γ δ ht.2]
  · -- right piece: Ioc → Icc, then match concatR
    rw [MeasureTheory.setLIntegral_congr Ioc_ae_eq_Icc, ← hRightIcc]
    refine setLIntegral_congr_fun measurableSet_Icc (fun t ht => ?_)
    rcases eq_or_lt_of_le ht.1 with h | h
    · -- t = 1/2 boundary (null, but prove pointwise anyway)
      rw [← h, deriv_concat_eq_L hγ hδ (by constructor <;> norm_num),
         concat_eq_L γ δ (by norm_num)]
      -- concatL γ (1/2) vs concatR δ (1/2): both derivs 0, values equal via match
      rw [(hasDerivAt_concatL_half hγ).deriv, (hasDerivAt_concatR_half hδ).deriv]
      have : concatL γ (1/2) = concatR δ (1/2) := by
        simp only [concatL, concatR]
        rw [show (2:ℝ)*(1/2) = 1 by norm_num, sprof_one, show (1:ℝ) - 1 = 0 by norm_num,
           sprof_zero, hγ.target, hδ.source]
      rw [this]
    · rw [deriv_concat_eq_R h, concat_eq_R γ δ (by linarith)]



end QOU.Archimedean.HyperbolicMetric
