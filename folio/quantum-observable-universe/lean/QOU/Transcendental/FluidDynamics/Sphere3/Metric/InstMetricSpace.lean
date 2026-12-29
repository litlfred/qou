import QOU.Transcendental.FluidDynamics.Sphere3.Metric.AngleTriangle
import QOU.Transcendental.FluidDynamics.Sphere3.Metric.NormSubSq

/-!
# The unit 3-sphere with its geodesic distance: definitions

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Metric`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Topology Set InnerProductGeometry Real

namespace QOU.FluidDynamics

local notation "⟪" x ", " y "⟫" => inner ℝ x y

namespace S3

noncomputable instance : MetricSpace S3 where
  dist_self p := angle_self (norm_ne_zero_iff.1 (by rw [p.norm_v]; exact one_ne_zero))
  dist_comm p q := angle_comm _ _
  dist_triangle p q r := angle_triangle p.norm_v q.norm_v r.norm_v
  eq_of_dist_eq_zero {p q} h := by
    have h1 := norm_sub_sq p q
    rw [h, cos_zero, mul_one, sub_self] at h1
    exact S3.ext (sub_eq_zero.1 (norm_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 h1)))

end S3

end QOU.FluidDynamics
