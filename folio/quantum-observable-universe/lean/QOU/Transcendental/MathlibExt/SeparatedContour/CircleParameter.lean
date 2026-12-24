/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.AnalyticIntegralThree
import Mathlib.MeasureTheory.Integral.CircleIntegral

/-!
# A circle integral depends analytically on parameters

Archimedean step: T3 `analyticAt_circleIntegral`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.SeparatedContour

/-- The integral over a fixed circle of a function that is analytic near the circle, jointly with three parameters. -/
theorem analyticAt_circleIntegral {F : ℂ × ℂ × ℂ → ℂ → ℂ} {x₀ : ℂ × ℂ × ℂ} {c : ℂ} {R : ℝ} (hR : 0 ≤ R)
    (h : ∀ u ∈ sphere c R, AnalyticAt ℂ (fun y : (ℂ × ℂ × ℂ) × ℂ => F y.1 y.2) (x₀, u)) :
    AnalyticAt ℂ (fun x => ∮ u in C(c, R), F x u) x₀ := by
  have hK := isCompact_sphere c R
  have hc0 : ContinuousOn (F x₀) (sphere c R) := fun u hu =>
    (ContinuousAt.comp (g := fun y : (ℂ × ℂ × ℂ) × ℂ => F y.1 y.2) (f := fun u => (x₀, u)) (h u hu).continuousAt
      (by fun_prop)).continuousWithinAt
  obtain ⟨M, hM⟩ := hK.exists_bound_of_continuousOn hc0
  have key : ∀ᶠ x in 𝓝 x₀, ∀ u ∈ sphere c R,
      AnalyticAt ℂ (fun y : (ℂ × ℂ × ℂ) × ℂ => F y.1 y.2) (x, u) ∧ ‖F x u‖ ≤ M + 1 := by
    refine hK.eventually_forall_of_forall_eventually fun u hu => ?_
    refine (h u hu).eventually_analyticAt.and ?_
    have := (h u hu).continuousAt.norm.eventually_lt_const
      (show ‖F x₀ u‖ < M + 1 from (hM u hu).trans_lt (lt_add_one M))
    exact this.mono fun _ h => h.le
  have hmem : ∀ θ : ℝ, circleMap c R θ ∈ sphere c R := fun θ => circleMap_mem_sphere c hR θ
  have e : (fun x => ∮ u in C(c, R), F x u) =
      fun x => ∫ θ in Ioc 0 (2 * Real.pi), (circleMap 0 R θ * I) * F x (circleMap c R θ) := by
    funext x
    rw [circleIntegral, intervalIntegral.integral_of_le Real.two_pi_pos.le]
    simp only [deriv_circleMap, smul_eq_mul]
  rw [e]
  refine analyticAt_integral_three (g := fun _ => R * (M + 1)) ?_ ?_ ?_ (integrable_const _)
  · filter_upwards [key] with x hx
    refine Continuous.aestronglyMeasurable ?_
    refine (by fun_prop : Continuous fun θ : ℝ => circleMap 0 R θ * I).mul ?_
    rw [continuous_iff_continuousAt]
    exact fun θ => ContinuousAt.comp (g := fun y : (ℂ × ℂ × ℂ) × ℂ => F y.1 y.2) (f := fun θ : ℝ => (x, circleMap c R θ))
      (hx _ (hmem θ)).1.continuousAt (by fun_prop)
  · filter_upwards [key] with x hx θ
    exact analyticAt_const.mul (AnalyticAt.comp (g := fun y : (ℂ × ℂ × ℂ) × ℂ => F y.1 y.2)
      (f := fun x => (x, circleMap c R θ)) (hx _ (hmem θ)).1 (by fun_prop))
  · filter_upwards [key] with x hx θ
    rw [norm_mul, norm_mul, norm_I, mul_one, norm_circleMap_zero, abs_of_nonneg hR]
    exact mul_le_mul_of_nonneg_left (hx _ (hmem θ)).2 hR

end Complex.SeparatedContour
