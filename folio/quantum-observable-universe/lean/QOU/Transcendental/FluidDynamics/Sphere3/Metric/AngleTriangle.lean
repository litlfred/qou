import QOU.Transcendental.FluidDynamics.Sphere3.Metric.Defs

/-!
# The unit 3-sphere with its geodesic distance: `angle_triangle`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Metric`.

Archimedean step: T3 `angle_triangle`

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Topology Set InnerProductGeometry Real

namespace QOU.FluidDynamics

local notation "⟪" x ", " y "⟫" => inner ℝ x y

namespace S3

/-- The triangle inequality for angles of unit vectors. -/
lemma angle_triangle {x y z : E4} (hx : ‖x‖ = 1) (hy : ‖y‖ = 1) (hz : ‖z‖ = 1) :
    angle x z ≤ angle x y + angle y z := by
  by_cases h : π ≤ angle x y + angle y z
  · exact (angle_le_pi _ _).trans h
  push_neg at h
  have a0 := angle_nonneg x y
  have b0 := angle_nonneg y z
  rw [← strictAntiOn_cos.le_iff_ge ⟨by linarith, h.le⟩ ⟨angle_nonneg _ _, angle_le_pi _ _⟩, cos_add]
  have c1 : cos (angle x y) = ⟪x, y⟫ := by rw [cos_angle, hx, hy]; simp
  have c2 : cos (angle y z) = ⟪y, z⟫ := by rw [cos_angle, hy, hz]; simp
  have c3 : cos (angle x z) = ⟪x, z⟫ := by rw [cos_angle, hx, hz]; simp
  have hyy : ⟪y, y⟫ = 1 := by rw [real_inner_self_eq_norm_sq, hy, one_pow]
  have n1 : ‖x - ⟪x, y⟫ • y‖ = sin (angle x y) := by
    refine (pow_left_inj₀ (norm_nonneg _) (sin_angle_nonneg _ _) two_ne_zero).1 ?_
    rw [sin_sq, c1, @norm_sub_sq_real, norm_smul, hx, hy, inner_smul_right, Real.norm_eq_abs, mul_one,
      sq_abs]; ring
  have n2 : ‖z - ⟪y, z⟫ • y‖ = sin (angle y z) := by
    refine (pow_left_inj₀ (norm_nonneg _) (sin_angle_nonneg _ _) two_ne_zero).1 ?_
    rw [sin_sq, c2, @norm_sub_sq_real, norm_smul, hz, hy, inner_smul_right, Real.norm_eq_abs, mul_one,
      sq_abs, real_inner_comm]; ring
  have h1 := neg_le_of_abs_le (abs_real_inner_le_norm (x - ⟪x, y⟫ • y) (z - ⟪y, z⟫ • y))
  rw [n1, n2] at h1
  have h2 : ⟪x - ⟪x, y⟫ • y, z - ⟪y, z⟫ • y⟫ = ⟪x, z⟫ - ⟪x, y⟫ * ⟪y, z⟫ := by
    simp only [inner_sub_left, inner_sub_right, inner_smul_right, real_inner_smul_left, hyy]; ring
  rw [h2] at h1
  rw [c1, c2, c3]; linarith

end S3

end QOU.FluidDynamics
