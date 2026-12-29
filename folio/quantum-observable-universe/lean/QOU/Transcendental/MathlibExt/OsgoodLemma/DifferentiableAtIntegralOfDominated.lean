/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.Complex.Liouville
import Mathlib.Analysis.Calculus.ParametricIntegral

/-!
# An integral of functions holomorphic in a parameter, dominated on a disc, is holomorphic

Archimedean step: T3 `differentiableAt_integral_of_dominated`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

/-- An integral of functions holomorphic in a parameter, dominated on a disc, is holomorphic. -/
theorem differentiableAt_integral_of_dominated {α : Type*} [MeasurableSpace α] {μ : Measure α}
    {F : ℂ → α → ℂ} {g : α → ℝ} {z₀ : ℂ} {r : ℝ} (hr : 0 < r)
    (hm : ∀ z ∈ ball z₀ r, AEStronglyMeasurable (F z) μ)
    (hd : ∀ x, DifferentiableOn ℂ (fun z => F z x) (ball z₀ r))
    (hb : ∀ z ∈ ball z₀ r, ∀ x, ‖F z x‖ ≤ g x) (hg : Integrable g μ) :
    DifferentiableAt ℂ (fun z => ∫ x, F z x ∂μ) z₀ := by
  have hr2 : (0:ℝ) < r / 2 := by positivity
  have hsub : ∀ z ∈ ball z₀ (r/2), closedBall z (r/4) ⊆ ball z₀ r := fun z hz y hy => by
    rw [mem_ball] at *; rw [mem_closedBall] at hy
    linarith [dist_triangle y z z₀]
  have hda : ∀ x, ∀ z ∈ ball z₀ r, HasDerivAt (fun z => F z x) (deriv (fun z => F z x) z) z := fun x z hz =>
    ((hd x).differentiableAt (isOpen_ball.mem_nhds hz)).hasDerivAt
  have hz0 := mem_ball_self (x := z₀) hr
  refine (hasDerivAt_integral_of_dominated_loc_of_deriv_le (F := F) (F' := fun z x => deriv (fun z => F z x) z)
    (bound := fun x => g x / (r/4)) (s := Metric.ball z₀ (r / 2)) (ball_mem_nhds z₀ hr2)
    (eventually_of_mem (ball_mem_nhds z₀ hr) hm)
    (hg.mono' (hm _ hz0) (Eventually.of_forall (hb _ hz0))) ?_ (Eventually.of_forall fun x z hz => ?_)
    (hg.div_const _) (Eventually.of_forall fun x z hz => hda x z (ball_subset_ball (by linarith) hz))).2.differentiableAt
  · -- measurability of the derivative
    let u : ℕ → ℂ := fun n => ((r/2 / (n + 1) : ℝ) : ℂ)
    have hu0 : ∀ n, u n ≠ 0 := fun n => by simp only [u]; exact_mod_cast (by positivity : r/2/((n:ℝ)+1) ≠ 0)
    have hut : Tendsto u atTop (𝓝 0) := by
      have : Tendsto (fun n : ℕ => r/2 / ((n:ℝ) + 1)) atTop (𝓝 0) := by
        simpa [div_eq_mul_inv] using (tendsto_one_div_add_atTop_nhds_zero_nat ).const_mul (r/2)
      have h := (Complex.continuous_ofReal.tendsto 0).comp this
      rw [Complex.ofReal_zero] at h; exact h
    have hum : ∀ n, z₀ + u n ∈ ball z₀ r := fun n => by
      rw [mem_ball, dist_eq_norm, add_sub_cancel_left, Complex.norm_real, Real.norm_of_nonneg (by positivity)]
      calc r/2/((n:ℝ)+1) ≤ r/2 := div_le_self (by positivity) (by linarith [n.cast_nonneg (α := ℝ)])
        _ < r := by linarith
    refine aestronglyMeasurable_of_tendsto_ae atTop (f := fun n x => (u n)⁻¹ • (F (z₀ + u n) x - F z₀ x))
      (fun n => ((hm _ (hum n)).sub (hm _ hz0)).const_smul ((u n)⁻¹)) (Eventually.of_forall fun x => ?_)
    exact (hasDerivAt_iff_tendsto_slope_zero.1 (hda x z₀ hz0)).comp
      (tendsto_nhdsWithin_iff.2 ⟨hut, Eventually.of_forall hu0⟩)
  · refine Complex.norm_deriv_le_of_forall_mem_sphere_norm_le (by positivity) ?_ fun y hy =>
      hb y (hsub z hz (sphere_subset_closedBall hy)) x
    exact DifferentiableOn.diffContOnCl ((hd x).mono (closure_ball_subset_closedBall.trans (hsub z hz)))
