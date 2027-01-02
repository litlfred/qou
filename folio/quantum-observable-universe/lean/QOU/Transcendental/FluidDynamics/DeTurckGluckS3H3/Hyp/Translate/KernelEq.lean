import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Translate.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Translate.DerivKernel
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Translate.DistMul
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Translate.GradCoshMul
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Translate.TransportMul

/-!
# The Biot–Savart integral in hyperbolic space as a convolution: `kernel_eq`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Translate`.

Archimedean step: T2 `kernel_eq`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

/-- **The kernel of the Biot–Savart integral.** -/
lemma kernel_eq (y : H3) {x : H3} (hx : x ≠ 1) (v : T3) :
    cross (H3.transport y (y * x) v) (deriv (DeTurckGluck.kernel .hyperbolic) (dist (y * x) y) • gradDist (y * x) y) =
      (1 / (4 * π)) • ker x v := by
  have hs := (sinh_pos_iff.2 (dist_pos.2 hx)).ne'
  have h1 : deriv (DeTurckGluck.kernel .hyperbolic) (dist (y * x) y) • gradDist (y * x) y = -((1 / (4 * π) * kp (ch x)) • hy x) := by
    rw [gradDist, gradCosh_mul, norm_neg, norm_hy, dist_mul, deriv_kernel (dist_pos.2 hx), ← ch, smul_neg, smul_neg, smul_smul,
      mul_assoc, mul_inv_cancel₀ hs, mul_one]
  have h2 := t_mul x
  have h3 := ch_sq x
  have hc := (add_pos (ch_pos x) one_pos).ne'
  have ht := x.pos.ne'
  have key : cross (hy x) ((inner ℝ (ax x) (flip v) / (x.t * (ch x + 1))) • ax x - flip v) = cross (hy x) (dhy x v) := by
    have hq : inner ℝ (ax x) (flip v) / (x.t * (ch x + 1)) * (x.t * (ch x + 1)) = inner ℝ (ax x) (flip v) :=
      div_mul_cancel₀ _ (mul_ne_zero ht hc)
    generalize inner ℝ (ax x) (flip v) / (x.t * (ch x + 1)) = r at *
    simp only [inner3, ax, flip, H3.e, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul] at hq
    refine PiLp.ext fun i => ?_
    simp only [inner3, ax, flip, H3.e, dhy, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3]
    simp at hq
    fin_cases i <;> simp <;> generalize ch x = c at * <;> generalize hy x = Y at * <;> generalize x.t = t at * <;> grind
  rw [h1, transport_mul, ker, ← key]
  refine PiLp.ext fun i => ?_
  simp only [PiLp.neg_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3]
  ring

end QOU.FluidDynamics.H3
