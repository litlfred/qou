import QOU.Transcendental.MathlibExt.PowerStateIntegral.Defs
import Mathlib.Analysis.Complex.Liouville

/-!
# Cauchy's estimate for the second Taylor coefficient

One step of `PowerStateIntegral.lean`.

The estimate for the first derivative, used twice.

Archimedean step: T3 coef2_le
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

/-- **Cauchy's estimate** for the coefficient of `s²`. -/
theorem coef2_le {f : ℂ → ℂ} {δ C : ℝ} (h0 : 0 < δ) (hf : DifferentiableOn ℂ f (Metric.ball 0 δ))
    (hC : ∀ s ∈ Metric.ball (0 : ℂ) δ, ‖f s‖ ≤ C) : ‖coef2 f‖ ≤ 8 * C / δ ^ 2 := by
  have d4 : 0 < δ / 4 := by linarith
  have sub : ∀ z ∈ Metric.closedBall (0 : ℂ) (δ / 4), Metric.closedBall z (δ / 4) ⊆ Metric.ball 0 δ := by
    intro z hz w hw
    rw [Metric.mem_closedBall] at hz hw
    rw [Metric.mem_ball]
    linarith [dist_triangle w z 0]
  have b1 : ∀ z ∈ Metric.closedBall (0 : ℂ) (δ / 4), ‖deriv f z‖ ≤ C / (δ / 4) := fun z hz =>
    norm_deriv_le_of_forall_mem_sphere_norm_le d4
      (DifferentiableOn.diffContOnCl (hf.mono (Metric.closure_ball_subset_closedBall.trans (sub z hz))))
      fun w hw => hC w (sub z hz (Metric.sphere_subset_closedBall hw))
  have b2 := norm_deriv_le_of_forall_mem_sphere_norm_le d4 (DifferentiableOn.diffContOnCl
    ((hf.deriv Metric.isOpen_ball).mono (Metric.closure_ball_subset_closedBall.trans
      (sub 0 (Metric.mem_closedBall_self d4.le))))) fun w hw => b1 w (Metric.sphere_subset_closedBall hw)
  rw [coef2, norm_div, norm_ofNat, div_le_iff₀ two_pos]
  refine b2.trans_eq ?_
  field_simp
  ring

end Complex.Faddeev
