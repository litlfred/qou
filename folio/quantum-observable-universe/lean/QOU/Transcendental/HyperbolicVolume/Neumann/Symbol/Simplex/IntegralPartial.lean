import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.IsCompactCorner
import Mathlib.MeasureTheory.Constructions.Pi
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.ContDiff.Basic
import Mathlib.Analysis.Calculus.ContDiff.RCLike
import Mathlib.Analysis.Calculus.Deriv.Prod

/-!
# The integral of a partial derivative over a simplex

Let `S` be the simplex `{x : xⱼ ≥ 0, Σ xⱼ ≤ 1}`. The integral of `∂ᵢ g` over `S` is the integral over the simplex of one dimension less of
the difference of the values of `g` at the two ends of each segment in the direction `i`.

Archimedean step: T3 integral_partial_corner
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.CornerSimplex
open MeasureTheory Set

/-- **The integral of a partial derivative over a simplex.** -/
theorem integral_partial_corner {n : ℕ} (i : Fin (n + 1)) {g : (Fin (n + 1) → ℝ) → ℂ} {U : Set (Fin (n + 1) → ℝ)} (hU : IsOpen U)
    (hS : corner ℝ (n + 1) ⊆ U) (hg : ContDiffOn ℝ 1 g U) :
    ∫ x in corner ℝ (n + 1), fderiv ℝ g x (Pi.single i 1) = ∫ r in corner ℝ n, (g (i.insertNth (1 - ∑ j, r j) r) - g (i.insertNth 0 r)) := by
  have hc : ContinuousOn (fun x => fderiv ℝ g x (Pi.single i 1)) U := (hg.continuousOn_fderiv_of_isOpen hU le_rfl).clm_apply continuousOn_const
  have hi : IntegrableOn (fun x => fderiv ℝ g x (Pi.single i 1)) (corner ℝ (n + 1)) := (hc.mono hS).integrableOn_compact (isCompact_corner _)
  have hm : ∀ n, MeasurableSet (corner ℝ n) := fun n => (isCompact_corner n).isClosed.measurableSet
  let F : (Fin (n + 1) → ℝ) → ℂ := (corner ℝ (n + 1)).indicator fun x => fderiv ℝ g x (Pi.single i 1)
  let e := MeasurableEquiv.piFinSuccAbove (fun _ : Fin (n + 1) => ℝ) i
  have he : MeasurePreserving e.symm := (volume_preserving_piFinSuccAbove (fun _ : Fin (n + 1) => ℝ) i).symm e
  have hF : Integrable F := (integrable_indicator_iff (hm _)).2 hi
  have hF' : Integrable (fun q : ℝ × (Fin n → ℝ) => F (i.insertNth q.1 q.2)) (volume.prod volume) :=
    (he.integrable_comp_emb e.symm.measurableEmbedding).2 hF
  rw [← integral_indicator (hm _), ← integral_indicator (hm _)]
  have h1 : ∫ x, F x = ∫ q : ℝ × (Fin n → ℝ), F (i.insertNth q.1 q.2) := (he.integral_comp e.symm.measurableEmbedding F).symm
  refine h1.trans ((integral_prod_symm _ hF').trans (integral_congr_ae (Filter.Eventually.of_forall fun r => ?_)))
  show ∫ t, F (i.insertNth t r) = _
  by_cases hr : r ∈ corner ℝ n
  · have h2 : 0 ≤ 1 - ∑ j, r j := by linarith [hr.2]
    rw [indicator_of_mem hr]
    have h3 : (fun t => F (i.insertNth t r)) = (Icc 0 (1 - ∑ j, r j)).indicator fun t => fderiv ℝ g (i.insertNth t r) (Pi.single i 1) := by
      funext t
      by_cases ht : t ∈ Icc 0 (1 - ∑ j, r j)
      · rw [indicator_of_mem ht]; exact indicator_of_mem ((insertNth_mem_corner i t r).2 ⟨hr, ht⟩) _
      · rw [indicator_of_notMem ht]; exact indicator_of_notMem (fun h => ht ((insertNth_mem_corner i t r).1 h).2) _
    have hline : ∀ t : ℝ, HasDerivAt (fun t => i.insertNth t r : ℝ → Fin (n + 1) → ℝ) (Pi.single i 1) t := fun t => by
      refine hasDerivAt_pi.2 fun j => ?_
      rcases Fin.eq_self_or_eq_succAbove i j with rfl | ⟨k, rfl⟩
      · simpa using hasDerivAt_id' t
      · simpa using hasDerivAt_const t (r k)
    have hin : ∀ t ∈ Icc 0 (1 - ∑ j, r j), i.insertNth t r ∈ U := fun t ht => hS ((insertNth_mem_corner i t r).2 ⟨hr, ht⟩)
    rw [h3, integral_indicator measurableSet_Icc, integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le h2]
    refine intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun t => g (i.insertNth t r)) (fun t ht => ?_) ?_
    · rw [uIcc_of_le h2] at ht
      exact ((hg.contDiffAt (hU.mem_nhds (hin t ht))).differentiableAt (by simp)).hasFDerivAt.comp_hasDerivAt t (hline t)
    · refine ContinuousOn.intervalIntegrable ?_
      rw [uIcc_of_le h2]
      exact hc.comp (fun t _ => (hline t).continuousAt.continuousWithinAt) hin
  · rw [indicator_of_notMem hr]
    refine (integral_congr_ae (Filter.Eventually.of_forall fun t => ?_)).trans (integral_zero _ _)
    exact indicator_of_notMem (fun h => hr ((insertNth_mem_corner i t r).1 h).1) _

end QOU.HyperbolicVolume.Neumann
