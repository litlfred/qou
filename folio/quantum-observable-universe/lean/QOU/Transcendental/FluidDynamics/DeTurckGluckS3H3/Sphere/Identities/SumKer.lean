import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Identities.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Identities.RelP
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Identities.RelPPrime

/-!
# The kernel of the Biot–Savart integral on the 3-sphere: the pointwise identities: `sum_ker`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Identities`.

Archimedean step: T2 `sum_ker`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6 (Key Lemma).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {z : S3} (hz : z ≠ 1)

include hz

/-- **The divergence of the kernel.** -/
lemma sum_ker (w : Fin 3 → T3) (v : T3) :
    ∑ a, inner ℝ (bas a) (ker' 1 a z v (w a)) = ∑ a, inner ℝ (bas a) (ker 1 z (w a)) := by
  have h1 := rel_p hz
  have h2 := rel_p' hz
  have h3 := re_im z
  simp only [Fin.sum_univ_three, inner3, ker', ker, im', cross_eq, bas]
  simp
  generalize im z 0 = x at *
  generalize im z 1 = y at *
  generalize im z 2 = t at *
  generalize kP' (re z) = p' at *
  generalize kP (re z) = p at *
  generalize kJ (re z) = j at *
  generalize re z = c at *
  grind

end QOU.FluidDynamics.S3
