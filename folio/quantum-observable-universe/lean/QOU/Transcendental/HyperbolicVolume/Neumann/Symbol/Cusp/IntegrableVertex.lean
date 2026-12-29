import QOU.Core.CornerSimplex
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.IsCompactCorner
import Mathlib.Analysis.Normed.Module.Ball.Pointwise
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.MeasureTheory.Constructions.HaarToSphere
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar

/-!
# Functions with a weak pole at a vertex of a simplex

Archimedean step: T3 integrableOn_corner_vertex
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set
open QOU.Core.CornerSimplex

/-- **A weak pole at a vertex is integrable.** -/
theorem integrableOn_corner_vertex {n : ℕ} {E : Type*} [NormedAddCommGroup E] {f : (Fin (n + 1) → ℝ) → E} (hf : ContinuousOn f (corner ℝ (n + 1) \ {0}))
    {C a : ℝ} (ha : 0 ≤ a) (han : a < n + 1) (hC : 0 ≤ C) (hb : ∀ q ∈ corner ℝ (n + 1) \ {0}, ‖f q‖ ≤ C * (∑ j, q j) ^ (-a)) :
    IntegrableOn f (corner ℝ (n + 1)) := by
  have hm : MeasurableSet (corner ℝ (n + 1)) := (isCompact_corner _).isClosed.measurableSet
  let g : ℝ → ℝ := (Iic 1).indicator fun y => C * y ^ (-a)
  have h1 : Integrable fun q : Fin (n + 1) → ℝ => g ‖q‖ := by
    rw [integrable_fun_norm_addHaar volume]
    have h2 : IntegrableOn (fun y : ℝ => C * y ^ ((n : ℝ) + -a)) (Ioc 0 1) :=
      ((intervalIntegral.intervalIntegrable_rpow' (by linarith)).1).const_mul C
    have h3 : IntegrableOn ((Iic 1).indicator fun y : ℝ => C * y ^ ((n : ℝ) + -a)) (Ioi 0) := by
      rw [IntegrableOn, integrable_indicator_iff measurableSet_Iic, IntegrableOn, Measure.restrict_restrict measurableSet_Iic, inter_comm, Ioi_inter_Iic]
      exact h2
    refine h3.congr_fun (fun y hy => ?_) measurableSet_Ioi
    have hy0 : (0 : ℝ) < y := hy
    simp only [g, Module.finrank_fin_fun, Nat.add_sub_cancel, smul_eq_mul]
    by_cases h4 : y ∈ Iic (1 : ℝ)
    · rw [indicator_of_mem h4, indicator_of_mem h4, Real.rpow_add hy0, Real.rpow_natCast]; ring
    · rw [indicator_of_notMem h4, indicator_of_notMem h4, mul_zero]
  have h0 : IntegrableOn f (corner ℝ (n + 1) \ {0}) := by
    refine Integrable.mono' h1.integrableOn (hf.aestronglyMeasurable (hm.diff (measurableSet_singleton 0))) ?_
    filter_upwards [ae_restrict_mem (hm.diff (measurableSet_singleton 0))] with q hq
    have hq0 : 0 < ‖q‖ := norm_pos_iff.2 hq.2
    have hs : ‖q‖ ≤ ∑ j, q j := (pi_norm_le_iff_of_nonneg (Finset.sum_nonneg fun j _ => hq.1.1 j)).2 fun j => by
      rw [Real.norm_of_nonneg (hq.1.1 j)]
      exact Finset.single_le_sum (fun j _ => hq.1.1 j) (Finset.mem_univ j)
    have h5 : ‖q‖ ∈ Iic (1 : ℝ) := hs.trans hq.1.2
    show _ ≤ (Iic 1).indicator _ _
    rw [indicator_of_mem h5]
    exact (hb q hq).trans (mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_nonpos hq0 hs (neg_nonpos.2 ha)) hC)
  exact h0.congr_set_ae (diff_null_ae_eq_self (measure_singleton _)).symm

end QOU.HyperbolicVolume.Neumann
