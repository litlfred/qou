import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.BiotSavart
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Translate.DerivKernel
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Translate.DistMul
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Translate.SmulGradDist
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Translate.TransportMul

/-!
# The kernels of the Biot–Savart integrals as functions on the group: `kernel_eq`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Translate`.

Archimedean step: T2 `kernel_eq`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {z : S3}

/-- **The kernel of the Biot–Savart integral.** -/
lemma kernel_eq (y : S3) (h1 : z ≠ 1) (h : z ≠ opp) (v : T3) :
    cross (S3.transport y (y * z) v) (deriv (DeTurckGluck.kernel .sphere) (dist (y * z) y) • gradDist (y * z) y) =
      (1 / (4 * π ^ 2)) • ker 1 z v := by
  have a0 := dist_pos.2 h1
  have a1 := dist_lt_pi h
  rw [transport_mul y h, dist_mul, smul_gradDist y h (q := 1 / (4 * π ^ 2) * kP (re z)) (by rw [deriv_kernel a0 a1, re_eq_cos]) h1, ker]
  refine PiLp.ext fun i => ?_
  simp only [PiLp.add_apply, PiLp.neg_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3]
  generalize inner ℝ (im z) v / (1 + re z) = t
  ring

end QOU.FluidDynamics.S3
