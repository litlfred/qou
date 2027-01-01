import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities.RelQ

/-!
# The pointwise identities for the kernel in hyperbolic space: `sum_ker`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities`.

Archimedean step: T2 `sum_ker`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

variable {x : H3} (hx : x ≠ 1)

include hx

/-- **The divergence of the kernel.** -/
lemma sum_ker (w : Fin 3 → T3) (v : T3) : ∑ a, ker' a x v (w a) a = ∑ a, ker x (w a) a - 2 * ker x v 2 := by
  have h1 := rel_q hx
  have h2 := t_mul x
  have h3 := ch_sq x
  simp only [Fin.sum_univ_three, ker', ker, kp, kp', dhy, dhy', hy', PiLp.add_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3]
  simp
  generalize kq' (ch x) = q' at *
  generalize kq (ch x) = q at *
  generalize ch x = c at *
  generalize hy x = Y at *
  generalize x.t = t at *
  grind

end QOU.FluidDynamics.H3
