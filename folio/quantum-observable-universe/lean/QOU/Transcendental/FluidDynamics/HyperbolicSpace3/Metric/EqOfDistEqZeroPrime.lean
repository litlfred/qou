import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric.CoshDist

/-!
# Hyperbolic 3-space, upper half-space model: `eq_of_dist_eq_zero'`

Part of `QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric`.

Archimedean step: T3 `eq_of_dist_eq_zero'`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open UpperHalfPlane Topology Set

namespace QOU.FluidDynamics

namespace H3

lemma eq_of_dist_eq_zero' {p q : H3} (h : dist p q = 0) : p = q := by
  have h1 := cosh_dist p q
  have hp := p.pos
  have hq := q.pos
  rw [h, Real.cosh_zero, left_eq_add, div_eq_zero_iff] at h1
  have h2 : ‖p.z - q.z‖ ^ 2 + (p.t - q.t) ^ 2 = 0 := h1.resolve_right (by positivity)
  have h3 : ‖p.z - q.z‖ ^ 2 = 0 := by nlinarith [sq_nonneg ‖p.z - q.z‖, sq_nonneg (p.t - q.t)]
  have h4 : (p.t - q.t) ^ 2 = 0 := by nlinarith [sq_nonneg ‖p.z - q.z‖, sq_nonneg (p.t - q.t)]
  exact H3.ext (sub_eq_zero.1 (norm_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 h3)))
    (sub_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 h4))

end H3

end QOU.FluidDynamics
