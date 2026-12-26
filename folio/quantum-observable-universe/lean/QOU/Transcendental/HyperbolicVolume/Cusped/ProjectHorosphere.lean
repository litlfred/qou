import QOU.Transcendental.HyperbolicVolume.Smearing.Near
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric

/-!
# The closest point of a horosphere at infinity

Archimedean step: T3 eq_of_dist_le_log
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics

/-- **Two points whose distance is at most the logarithm of the ratio of their heights lie over the same
point of `ℂ`.** -/
theorem eq_of_dist_le_log {p q : H3} (h : dist p q ≤ Real.log (p.t / q.t)) : p.z = q.z := by
  have hp := p.pos
  have hq := q.pos
  have h1 : Real.cosh (dist p q) ≤ Real.cosh (Real.log (p.t / q.t)) :=
    Real.cosh_le_cosh.2 (by rwa [abs_of_nonneg dist_nonneg, abs_of_nonneg (dist_nonneg.trans h)])
  rw [H3.cosh_dist, Real.cosh_log (div_pos hp hq)] at h1
  have h2 : 1 + (‖p.z - q.z‖ ^ 2 + (p.t - q.t) ^ 2) / (2 * p.t * q.t) -
      (p.t / q.t + (p.t / q.t)⁻¹) / 2 = ‖p.z - q.z‖ ^ 2 / (2 * p.t * q.t) := by
    field_simp; ring
  have h3 : ‖p.z - q.z‖ ^ 2 / (2 * p.t * q.t) ≤ 0 := by linarith
  have h4 : ‖p.z - q.z‖ ^ 2 ≤ 0 := by
    by_contra hn
    exact absurd h3 (not_le.2 (div_pos (not_le.1 hn) (by positivity)))
  exact sub_eq_zero.1 (norm_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 (le_antisymm h4 (sq_nonneg _))))

end QOU.HyperbolicVolume
