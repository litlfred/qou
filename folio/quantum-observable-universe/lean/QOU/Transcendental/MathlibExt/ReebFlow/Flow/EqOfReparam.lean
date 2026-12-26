import QOU.Transcendental.MathlibExt.ReebFlow.Flow.ExistsIntegralCurve

/-!
# Flow, step 3 of 3: `eq_of_reparam`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.Flow.IntegralCurveUnique`.

Archimedean step: T3 eq_of_reparam
-/

set_option autoImplicit false

open Set Topology MeasureTheory

open scoped ContDiff NNReal

namespace MathlibExt.LipschitzFlow

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {v : E → E}

/-- **Change of time.** -/
theorem eq_of_reparam {C : ℝ≥0} (hC : LipschitzWith C v) {γ c : ℝ → E} {r : ℝ → ℝ} {b B : ℝ}
    (hr : Continuous r) (hB : ∀ t ∈ Icc 0 b, |r t| ≤ B)
    (hγ : ∀ t, HasDerivAt γ (v (γ t)) t) (hc : ∀ t ∈ Icc 0 b, HasDerivAt c (r t • v (c t)) t)
    (h0 : γ 0 = c 0) : ∀ t ∈ Icc 0 b, γ (∫ x in (0 : ℝ)..t, r x) = c t := by
  have dS : ∀ t, HasDerivAt (fun t => ∫ x in (0 : ℝ)..t, r x) (r t) t := fun t =>
    intervalIntegral.integral_hasDerivAt_right (hr.intervalIntegrable _ _)
      (hr.stronglyMeasurableAtFilter _ _) hr.continuousAt
  have dγ : ∀ t, HasDerivAt (fun t => γ (∫ x in (0 : ℝ)..t, r x))
      (r t • v (γ (∫ x in (0 : ℝ)..t, r x))) t := fun t => (hγ _).scomp t (dS t)
  refine ODE_solution_unique_of_mem_Icc_right (v := fun t x => r t • v x) (s := fun _ => univ)
    (K := B.toNNReal * C) (fun t ht => ?_) (fun t _ => (dγ t).continuousAt.continuousWithinAt)
    (fun t _ => (dγ t).hasDerivWithinAt) (fun _ _ => mem_univ _)
    (fun t ht => (hc t ht).continuousAt.continuousWithinAt)
    (fun t ht => (hc t (Ico_subset_Icc_self ht)).hasDerivWithinAt) (fun _ _ => mem_univ _) (by simpa using h0)
  refine LipschitzOnWith.of_dist_le_mul fun x _ y _ => ?_
  have hb := hB t (Ico_subset_Icc_self ht)
  have hB0 : 0 ≤ B := (abs_nonneg _).trans hb
  rw [dist_eq_norm, ← smul_sub, norm_smul, Real.norm_eq_abs, ← dist_eq_norm, NNReal.coe_mul,
    Real.coe_toNNReal _ hB0, mul_assoc]
  exact mul_le_mul hb (hC.dist_le_mul x y) dist_nonneg hB0

end MathlibExt.LipschitzFlow
