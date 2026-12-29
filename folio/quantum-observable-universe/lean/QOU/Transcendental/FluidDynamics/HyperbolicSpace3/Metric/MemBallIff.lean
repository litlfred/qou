import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric.Coords

/-!
# Hyperbolic 3-space, upper half-space model: `mem_ball_iff`

Part of `QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric`.

Archimedean step: T3 `mem_ball_iff`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open UpperHalfPlane Topology Set

namespace QOU.FluidDynamics

namespace H3

/-- **A ball** is given by one inequality in the coordinates. -/
lemma mem_ball_iff (p q : H3) {R : ℝ} (hR : 0 < R) :
    q ∈ Metric.ball p R ↔
      ‖q.z - p.z‖ ^ 2 < 2 * q.t * p.t * Real.cosh R - q.t ^ 2 - p.t ^ 2 := by
  have hp := p.pos
  have hq := q.pos
  have h1 : dist q p < R ↔ Real.cosh (dist q p) < Real.cosh R := by
    rw [Real.cosh_lt_cosh, abs_of_nonneg (dist_nonneg' _ _), abs_of_pos hR]
  rw [Metric.mem_ball, h1, cosh_dist, ← lt_sub_iff_add_lt', div_lt_iff₀ (by positivity)]
  constructor <;> intro h <;> nlinarith

end H3

end QOU.FluidDynamics
