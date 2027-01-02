import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric

/-!
# The height changes slowly in the hyperbolic metric

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Existence`.

Archimedean step: T3 height_le_exp_dist
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.FluidDynamics

/-- **The logarithm of the height is 1-Lipschitz,** and the horizontal distance is bounded by the heights and the hyperbolic distance. -/
theorem height_le_exp_dist (p q : H3) : p.t ≤ Real.exp (dist p q) * q.t ∧
    ‖p.z - q.z‖ ^ 2 ≤ 2 * p.t * q.t * (Real.cosh (dist p q) - 1) := by
  have hp := p.pos
  have hq := q.pos
  have h := H3.cosh_dist p q
  have h1 : (‖p.z - q.z‖ ^ 2 + (p.t - q.t) ^ 2) = 2 * p.t * q.t * (Real.cosh (dist p q) - 1) := by
    rw [h, add_sub_cancel_left, mul_div_cancel₀ _ (by positivity)]
  refine ⟨?_, by linarith [sq_nonneg (p.t - q.t)]⟩
  have h2 : Real.cosh (Real.log (p.t / q.t)) ≤ Real.cosh (dist p q) := by
    rw [Real.cosh_log (div_pos hp hq), h, inv_div, div_add_div _ _ hq.ne' hp.ne', div_div, ← sub_le_iff_le_add', div_sub_one (by positivity),
      div_le_div_iff₀ (by positivity) (by positivity)]
    have : 0 ≤ ‖p.z - q.z‖ ^ 2 * (p.t * q.t) := by positivity
    nlinarith
  have h3 := (le_abs_self _).trans ((Real.cosh_le_cosh.1 h2).trans (abs_of_nonneg dist_nonneg).le)
  have h4 := Real.exp_le_exp.2 h3
  rwa [Real.exp_log (div_pos hp hq), div_le_iff₀ hq] at h4

end QOU.HyperbolicVolume.Neumann
