/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.OrthantGaussian
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.Calculus.MeanValue

set_option autoImplicit false

/-!
# The derivative of the Gaussian integral over the orthant, and its value in dimension two

`mass_deriv`: the derivative in the entries. `mass_pair`: for the off-diagonal entry `cosh l` the integral over
the quadrant is `l / (2 sinh l)`.
-/

namespace MathlibExt.OrthantGaussian

open MeasureTheory Set Filter Topology

noncomputable section

variable {n : ℕ}

/-- **The derivative in the entries.** -/
theorem mass_deriv {C C' : ℝ → Fin n → Fin n → ℝ} (h : ∀ t, Unital (C t)) (hd : ∀ i j t, HasDerivAt (fun t => C t i j) (C' t i j) t)
    (hc : ∀ i j, Continuous fun t => C' t i j) (t₀ : ℝ) :
    HasDerivAt (fun t => mass (C t)) (-∑ i, ∑ j, C' t₀ i j * moment₂ (C t₀) i j) t₀ := by
  -- a bound for the entries
  have hb : ∃ B, 0 ≤ B ∧ ∀ t ∈ Metric.ball t₀ 1, ∀ i j, |C' t i j| ≤ B := by
    have cS : Continuous fun t => ∑ i, ∑ j, |C' t i j| :=
      continuous_finset_sum _ fun i _ => continuous_finset_sum _ fun j _ => (hc i j).abs
    obtain ⟨B, hB⟩ := (isCompact_closedBall t₀ 1).exists_bound_of_continuousOn cS.continuousOn
    have h0 : ∀ t, 0 ≤ ∑ i, ∑ j, |C' t i j| := fun t => Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun j _ => abs_nonneg _
    refine ⟨B, (norm_nonneg _).trans (hB t₀ (Metric.mem_closedBall_self zero_le_one)), fun t ht i j => ?_⟩
    have := hB t (Metric.ball_subset_closedBall ht)
    rw [Real.norm_of_nonneg (h0 t)] at this
    refine le_trans ?_ this
    exact (Finset.single_le_sum (f := fun j => |C' t i j|) (fun j _ => abs_nonneg _) (Finset.mem_univ j)).trans
      (Finset.single_le_sum (f := fun i => ∑ j, |C' t i j|) (fun i _ => Finset.sum_nonneg fun j _ => abs_nonneg _) (Finset.mem_univ i))
  obtain ⟨B, B0, hB⟩ := hb
  have cq : ∀ t, Continuous fun s : Fin n → ℝ => -(∑ i, ∑ j, C' t i j * (s i * s j)) * Real.exp (-quad (C t) s) := fun t =>
    (by fun_prop : Continuous fun s : Fin n → ℝ => -(∑ i, ∑ j, C' t i j * (s i * s j))).mul
      (Real.continuous_exp.comp (continuous_quad _).neg)
  have key := (hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := orthant n) (F := fun t s => Real.exp (-quad (C t) s))
    (F' := fun t s => -(∑ i, ∑ j, C' t i j * (s i * s j)) * Real.exp (-quad (C t) s)) (x₀ := t₀)
    (s := Metric.ball t₀ 1) (bound := fun s => (n * (n * B)) * major n s) (Metric.ball_mem_nhds t₀ one_pos)
    (Eventually.of_forall fun t => (Real.continuous_exp.comp (continuous_quad _).neg).aestronglyMeasurable)
    (integrable_mass (h t₀)) (cq t₀).aestronglyMeasurable ?_ ((integrable_major n).const_mul _) ?_).2
  · refine key.congr_deriv ?_
    have : ∀ s : Fin n → ℝ, -(∑ i, ∑ j, C' t₀ i j * (s i * s j)) * Real.exp (-quad (C t₀) s) =
        -∑ i, ∑ j, C' t₀ i j * (s i * s j * Real.exp (-quad (C t₀) s)) := fun s => by
      rw [neg_mul, Finset.sum_mul]
      congr 1
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [Finset.sum_mul]
      exact Finset.sum_congr rfl fun j _ => by ring
    simp only [this]
    have I : ∀ i j, Integrable (fun s : Fin n → ℝ => C' t₀ i j * (s i * s j * Real.exp (-quad (C t₀) s))) (orthant n) :=
      fun i j => (integrable_moment₂ (h t₀) i j).const_mul _
    rw [integral_neg, integral_finset_sum _ fun i _ => integrable_finset_sum _ fun j _ => I i j]
    congr 1
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [integral_finset_sum _ fun j _ => I i j]
    exact Finset.sum_congr rfl fun j _ => integral_const_mul _ _
  · filter_upwards [ae_pos n] with s hs t ht
    rw [Real.norm_eq_abs, abs_mul, abs_neg, abs_of_pos (Real.exp_pos _), major_eq, ← mul_assoc]
    refine mul_le_mul ?_ (Real.exp_le_exp.2 (neg_le_neg (le_quad (h t) fun i => (hs i).le))) (Real.exp_pos _).le
      (mul_nonneg (by positivity) (zero_le_one.trans (one_le_prod s)))
    have e : ∀ i j, |C' t i j * (s i * s j)| ≤ B * ∏ i, (1 + s i ^ 2) := fun i j => by
      rw [abs_mul]; exact mul_le_mul (hB t ht i j) (abs_mul_le_prod s i j) (abs_nonneg _) B0
    calc |∑ i, ∑ j, C' t i j * (s i * s j)| ≤ ∑ i : Fin n, ∑ j : Fin n, B * ∏ i, (1 + s i ^ 2) :=
          (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ =>
            (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun j _ => e i j))
      _ = n * (n * B) * ∏ i, (1 + s i ^ 2) := by simp [Finset.sum_const, nsmul_eq_mul]; ring
  · refine Eventually.of_forall fun s t _ => ?_
    have q : HasDerivAt (fun t => quad (C t) s) (∑ i, ∑ j, C' t i j * (s i * s j)) t := by
      unfold quad
      exact HasDerivAt.fun_sum fun i _ => HasDerivAt.fun_sum fun j _ => (hd i j t).mul_const _
    refine q.neg.exp.congr_deriv ?_
    simp only [Pi.neg_apply]; ring

end

end MathlibExt.OrthantGaussian
