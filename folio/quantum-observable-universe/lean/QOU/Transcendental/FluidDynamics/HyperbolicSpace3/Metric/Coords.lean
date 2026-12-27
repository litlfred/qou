import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric.DistNonnegPrime
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric.LeOfCoshLe
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric.EqOfDistEqZeroPrime

/-!
# Hyperbolic 3-space, upper half-space model: definitions

Part of `QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open UpperHalfPlane Topology Set

namespace QOU.FluidDynamics

namespace H3

noncomputable instance : MetricSpace H3 where
  dist_self p := by rw [dist_def, sub_self, norm_zero, dist_self]
  dist_comm p q := by
    refine le_antisymm (le_of_cosh_le (dist_nonneg' _ _) (dist_nonneg' _ _) (le_of_eq ?_))
      (le_of_cosh_le (dist_nonneg' _ _) (dist_nonneg' _ _) (le_of_eq ?_)) <;>
    · rw [cosh_dist, cosh_dist, norm_sub_rev]; ring
  dist_triangle p q r := by
    have e2 : dist q r = dist (pt ‖p.z - q.z‖ q.t q.pos)
        (pt (‖p.z - q.z‖ + ‖q.z - r.z‖) r.t r.pos) := by
      refine le_antisymm (le_of_cosh_le (dist_nonneg' _ _) dist_nonneg (le_of_eq ?_))
        (le_of_cosh_le dist_nonneg (dist_nonneg' _ _) (le_of_eq ?_)) <;>
      · rw [cosh_dist, cosh_dist_pt]; ring
    have h : dist p r ≤ dist (pt 0 p.t p.pos) (pt (‖p.z - q.z‖ + ‖q.z - r.z‖) r.t r.pos) := by
      refine le_of_cosh_le (dist_nonneg' _ _) dist_nonneg ?_
      have hp := p.pos
      have hr := r.pos
      rw [cosh_dist, cosh_dist_pt, zero_sub, neg_sq]
      have h1 : ‖p.z - r.z‖ ≤ ‖p.z - q.z‖ + ‖q.z - r.z‖ := norm_sub_le_norm_sub_add_norm_sub _ _ _
      gcongr
    rw [e2]
    exact h.trans (dist_triangle _ _ _)
  eq_of_dist_eq_zero := eq_of_dist_eq_zero'

/-- The coordinates. -/
def coords (p : H3) : ℂ × ℝ := (p.z, p.t)

end H3

end QOU.FluidDynamics
