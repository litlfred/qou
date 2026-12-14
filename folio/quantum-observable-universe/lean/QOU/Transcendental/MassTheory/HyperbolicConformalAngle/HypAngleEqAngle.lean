import Mathlib.Geometry.Euclidean.Angle.Unoriented.Basic

/-!
# `HyperbolicConformalAngle`, step 1 of 2: `hypAngle_eq_angle`

Split from `QOU.Transcendental.MassTheory.HyperbolicConformalAngle` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicConformalAngle.lean`.

Archimedean step: T3 hypAngle_eq_angle
-/

namespace QOU.Archimedean

open RealInnerProductSpace

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- **The hyperbolic angle between tangent vectors `u, v` at height `z`** in the
upper half-space model.  The conformal factor `z⁻²` multiplies the Euclidean
inner product; the induced norms carry the same factor under a square root. -/
noncomputable def hypAngle (z : ℝ) (u v : V) : ℝ :=
  Real.arccos
    (((z ^ 2)⁻¹ * ⟪u, v⟫) /
      (Real.sqrt ((z ^ 2)⁻¹ * ‖u‖ ^ 2) * Real.sqrt ((z ^ 2)⁻¹ * ‖v‖ ^ 2)))

/-- **CONFORMALITY (the linchpin).**  For every `z > 0`, the hyperbolic angle at
height `z` equals the Euclidean angle between the same tangent vectors — the
`z⁻²` conformal factor cancels between numerator and denominator.

In particular the right-hand side does not mention `z`, so the hyperbolic angle
is **height-independent**: the same two tangent directions subtend the same
hyperbolic angle at every height. -/
theorem hypAngle_eq_angle {z : ℝ} (hz : 0 < z) (u v : V) :
    hypAngle z u v = InnerProductGeometry.angle u v := by
  have hz2 : ((z : ℝ) ^ 2)⁻¹ ≠ 0 := inv_ne_zero (pow_ne_zero 2 (ne_of_gt hz))
  have su : Real.sqrt ((z ^ 2)⁻¹ * ‖u‖ ^ 2) = z⁻¹ * ‖u‖ := by
    rw [Real.sqrt_mul (by positivity), Real.sqrt_sq (norm_nonneg _), Real.sqrt_inv,
      Real.sqrt_sq_eq_abs, abs_of_pos hz]
  have sv : Real.sqrt ((z ^ 2)⁻¹ * ‖v‖ ^ 2) = z⁻¹ * ‖v‖ := by
    rw [Real.sqrt_mul (by positivity), Real.sqrt_sq (norm_nonneg _), Real.sqrt_inv,
      Real.sqrt_sq_eq_abs, abs_of_pos hz]
  unfold hypAngle InnerProductGeometry.angle
  congr 1
  rw [su, sv,
    show z⁻¹ * ‖u‖ * (z⁻¹ * ‖v‖) = (z ^ 2)⁻¹ * (‖u‖ * ‖v‖) by rw [pow_two, mul_inv]; ring,
    mul_div_mul_left _ _ hz2]

end QOU.Archimedean
