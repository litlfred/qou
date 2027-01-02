import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.BiotSavart
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Translate.GradDistMul

/-!
# The kernels of the Biot–Savart integrals as functions on the group: `smul_gradDist`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Translate`.

Archimedean step: T2 `smul_gradDist`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {z : S3}

/-- The derivative of a function of the distance, times the gradient of the distance. -/
lemma smul_gradDist (y : S3) (h : z ≠ opp) {d q : ℝ} (hd : d = q * sin (dist z 1)) (h1 : z ≠ 1) :
    d • gradDist (y * z) y = -(q • im z) := by
  have hs := (sin_pos_of_pos_of_lt_pi (dist_pos.2 h1) (dist_lt_pi h)).ne'
  rw [gradDist_mul y h, hd, smul_neg, smul_smul, mul_assoc, mul_inv_cancel₀ hs, mul_one]

end QOU.FluidDynamics.S3
