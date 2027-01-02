import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Identities.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Identities.RelP

/-!
# The kernel of the Biot–Savart integral on the 3-sphere: the pointwise identities: `sum_left`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Identities`.

Archimedean step: T2 `sum_left`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6 (Key Lemma).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {z : S3} (hz : z ≠ 1)

include hz

/-- **The comparison with left translation.** -/
lemma sum_left (v : T3) :
    ∑ a, (kP (re z) * -im z a * inner ℝ (im z) v + kJ (re z) * inner ℝ (im' a z) v) • bas a =
      kQ (re z) • cross (im z) v - v - ker 1 z v := by
  have h1 := rel_p hz
  have h3 := re_im z
  refine PiLp.ext fun i => ?_
  simp only [Fin.sum_univ_three, inner3, ker, im', kQ, PiLp.add_apply, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3,
    bas_apply]
  generalize kP (re z) = p at *
  generalize kJ (re z) = j at *
  generalize re z = c at *
  generalize im z = Z at *
  fin_cases i <;> simp <;> grind

end QOU.FluidDynamics.S3
