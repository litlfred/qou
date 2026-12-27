/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.ODE.Gronwall
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# A flow does not join two points

Two solutions of `y' = V (t, y)` that agree at one time agree at every time. The field `V` is
continuously differentiable, the space has finite dimension, and the interval of times is open.

Archimedean step: T3 flow_injective
-/

namespace QOU.FluidDynamics.FrozenVortex

open Set Metric

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]

/-- **Different points stay different.** -/
theorem flow_injective {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) {V : ℝ × E → E}
    (hV : ∀ t ∈ I, ∀ y, ContDiffAt ℝ 1 V (t, y)) {f g : ℝ → E}
    (hf : ∀ t ∈ I, HasDerivAt f (V (t, f t)) t) (hg : ∀ t ∈ I, HasDerivAt g (V (t, g t)) t)
    {s t : ℝ} (hs : s ∈ I) (ht : t ∈ I) (h : f t = g t) : f s = g s := by
  haveI : ProperSpace E := FiniteDimensional.proper ℝ E
  have oc : OrdConnected I := hc.ordConnected
  obtain ⟨a, ha, haI⟩ : ∃ a < min s t, a ∈ I := by
    have hm : min s t ∈ I := by rcases min_choice s t with e | e <;> rw [e] <;> assumption
    obtain ⟨ε, he, hb⟩ := Metric.isOpen_iff.1 hI _ hm
    refine ⟨min s t - ε / 2, by linarith, hb ?_⟩
    rw [mem_ball, Real.dist_eq, abs_sub_comm, abs_of_pos] <;> linarith
  obtain ⟨b, hb, hbI⟩ : ∃ b > max s t, b ∈ I := by
    have hm : max s t ∈ I := by rcases max_choice s t with e | e <;> rw [e] <;> assumption
    obtain ⟨ε, he, hb⟩ := Metric.isOpen_iff.1 hI _ hm
    refine ⟨max s t + ε / 2, by linarith, hb ?_⟩
    rw [mem_ball, Real.dist_eq, abs_of_pos] <;> linarith
  have sub : Icc a b ⊆ I := oc.out haI hbI
  have cf : ContinuousOn f (Icc a b) := fun r hr => (hf r (sub hr)).continuousAt.continuousWithinAt
  have cg : ContinuousOn g (Icc a b) := fun r hr => (hg r (sub hr)).continuousAt.continuousWithinAt
  obtain ⟨Rf, hRf⟩ := isCompact_Icc.exists_bound_of_continuousOn cf
  obtain ⟨Rg, hRg⟩ := isCompact_Icc.exists_bound_of_continuousOn cg
  let R := max Rf Rg
  have cV : ContinuousOn (fderiv ℝ V) (Icc a b ×ˢ closedBall (0 : E) R) := fun z hz =>
    ((hV z.1 (sub hz.1) z.2).fderiv_right (m := 0) (by simp)).continuousAt.continuousWithinAt
  obtain ⟨K, hK⟩ := (isCompact_Icc.prod (isCompact_closedBall (0 : E) R)).exists_bound_of_continuousOn cV
  have inr1 : ‖ContinuousLinearMap.inr ℝ ℝ E‖ ≤ 1 :=
    ContinuousLinearMap.opNorm_le_bound _ zero_le_one fun v => by simp [Prod.norm_def]
  have lip : ∀ r ∈ Ioo a b, LipschitzOnWith K.toNNReal (fun y => V (r, y)) (closedBall (0 : E) R) := by
    intro r hr
    have hr' := Ioo_subset_Icc_self hr
    refine (convex_closedBall (0 : E) R).lipschitzOnWith_of_nnnorm_hasFDerivWithin_le
      (f' := fun y => (fderiv ℝ V (r, y)).comp (ContinuousLinearMap.inr ℝ ℝ E)) (fun y hy => ?_)
      fun y hy => ?_
    · have l : HasFDerivAt (fun y : E => (r, y)) (ContinuousLinearMap.inr ℝ ℝ E) y :=
        hasFDerivAt_prodMk_right r y
      have d := ((hV r (sub hr') y).differentiableAt le_rfl).hasFDerivAt.comp y l
      exact d.hasFDerivWithinAt
    · rw [← NNReal.coe_le_coe, coe_nnnorm]
      refine le_trans ?_ (Real.le_coe_toNNReal K)
      refine (ContinuousLinearMap.opNorm_comp_le _ _).trans ?_
      refine (mul_le_of_le_one_right (norm_nonneg _) inr1).trans ?_
      exact hK (r, y) ⟨hr', hy⟩
  have mem : ∀ r, a < min s t → max s t < b → (r = s ∨ r = t) → r ∈ Ioo a b := by
    rintro r h1 h2 (rfl | rfl)
    · exact ⟨lt_of_lt_of_le h1 (min_le_left _ _), lt_of_le_of_lt (le_max_left _ _) h2⟩
    · exact ⟨lt_of_lt_of_le h1 (min_le_right _ _), lt_of_le_of_lt (le_max_right _ _) h2⟩
  exact ODE_solution_unique_of_mem_Icc (v := fun r y => V (r, y)) lip (mem t ha hb (Or.inr rfl)) cf
    (fun r hr => hf r (sub (Ioo_subset_Icc_self hr)))
    (fun r hr => mem_closedBall_zero_iff.2
      ((hRf r (Ioo_subset_Icc_self hr)).trans (le_max_left _ _))) cg
    (fun r hr => hg r (sub (Ioo_subset_Icc_self hr)))
    (fun r hr => mem_closedBall_zero_iff.2
      ((hRg r (Ioo_subset_Icc_self hr)).trans (le_max_right _ _))) h
    (Ioo_subset_Icc_self (mem s ha hb (Or.inl rfl)))

end QOU.FluidDynamics.FrozenVortex
