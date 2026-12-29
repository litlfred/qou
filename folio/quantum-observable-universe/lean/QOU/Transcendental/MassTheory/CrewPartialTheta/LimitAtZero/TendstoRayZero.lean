import QOU.Transcendental.MassTheory.CrewPartialTheta.LimitAtZero.FactorRay

/-!
# Resurgence of partial theta series: the limit of the partial theta series at 0: `tendsto_ray_zero`

A step of `LimitAtZero`.

Archimedean step: T2 tendsto_ray_zero
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- The ray integral is continuous at `0` in a sector which stays away from the ray. -/
theorem tendsto_ray_zero {G : ℂ → ℂ} (hG : RayDecay G) (a : ℝ) {q β c : ℝ} (hq : 0 ≤ q)
    (h0 : 0 < β) (h1 : β < π) (hc : 0 < c) {S : Set ℂ}
    (hS : ∀ w ∈ S, w ≠ 0 ∧ c ≤ |Real.sin (w.arg - β)|) :
    Tendsto (ray G a (-q) β) (𝓝[S] 0) (𝓝 (ray G a 0 β 0)) := by
  have hi : Integrable fun y : ℝ => intg G a 0 0 (y + β * I) := by
    have h2 := integrable_intg hG a 0 (Real.sin_pos_of_pos_of_lt_pi h0 h1) (w := -exp (β * I))
      (by rw [neg_mul, neg_neg, ← exp_add, add_neg_cancel, exp_zero]; exact one_mem_slitPlane)
    simpa [intg] using h2
  refine tendsto_integral_filter_of_dominated_convergence
    (fun y => ‖intg G a 0 0 (y + β * I)‖ * c ^ (-q)) ?_ ?_ (hi.norm.mul_const _) ?_
  · refine eventually_nhdsWithin_of_forall fun w hw => ?_
    refine (continuous_intg hG a _ (Real.sin_pos_of_pos_of_lt_pi h0 h1)
      (neg_factor_mem (hS w hw).1 fun h => ?_)).aestronglyMeasurable
    have := (hS w hw).2
    rw [h, abs_zero] at this; linarith
  · refine eventually_nhdsWithin_of_forall fun w hw => .of_forall fun y => ?_
    simp only [intg, zero_mul, sub_zero, one_cpow, mul_one]
    rw [norm_mul]
    gcongr
    refine norm_cpow_neg_le hc ((hS w hw).2.trans ?_) hq
    rw [factor_ray]; exact sin_le_norm _
  · refine .of_forall fun y => ?_
    refine Tendsto.mono_left ?_ nhdsWithin_le_nhds
    have : ContinuousAt (fun w : ℂ => intg G a (-q) w (y + β * I)) 0 := by
      refine continuousAt_const.mul (ContinuousAt.cpow
          (f := fun w : ℂ => 1 - w * exp (-(y + β * I)))
        (by fun_prop) continuousAt_const (by simp))
    have h2 := this.tendsto
    simp only [intg, zero_mul, sub_zero, one_cpow] at h2 ⊢
    exact h2

end MathlibExt.PartialTheta
