import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Identities.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Identities.RelP
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Identities.RelPPrime

/-!
# The kernel of the Biot–Savart integral on the 3-sphere: the pointwise identities: `sum_ker_bas`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Identities`.

Archimedean step: T2 `sum_ker_bas`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6 (Key Lemma).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {z : S3} (hz : z ≠ 1)

include hz

/-- **The kernel applied to a gradient.** -/
lemma sum_ker_bas : ∑ a, ker' (-1) a z (bas a) 0 = 0 := by
  have h1 := rel_p hz
  have h2 := rel_p' hz
  have h3 := re_im z
  refine PiLp.ext fun i => ?_
  simp only [Fin.sum_univ_three, ker', im', PiLp.add_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3, bas_apply, PiLp.zero_apply]
  generalize kP' (re z) = p' at *
  generalize kP (re z) = p at *
  generalize kJ (re z) = j at *
  generalize re z = c at *
  generalize im z = Z at *
  fin_cases i <;> simp <;> grind

end QOU.FluidDynamics.S3
