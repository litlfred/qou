import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Identities.Defs

/-!
# The kernel of the Biot–Savart integral on the 3-sphere: the pointwise identities: `hasDerivAt_ker`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Identities`.

Archimedean step: T2 `hasDerivAt_ker`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6 (Key Lemma).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

lemma hasDerivAt_ker (e : ℝ) (a : Fin 3) {z : S3} (hz : z ≠ 1) {V : ℝ → T3} {w : T3} (hV : HasDerivAt V w 0) :
    HasDerivAt (fun s => ker e (flow a s * z) (V s)) (ker' e a z (V 0) w) 0 := by
  have hp := hasDerivAt_comp_re a (hasDerivAt_kP (re_lt hz))
  have hc := hasDerivAt_re a z
  have hi := hasDerivAt_im a z
  have h1 := hasDerivAt_cross hi hV
  refine (hp.smul ((hc.smul h1).add ((hasDerivAt_cross hi h1).const_smul e))).congr_deriv ?_
  simp only [flow_zero, ker', Pi.add_apply, Pi.smul_apply', Pi.smul_apply]
  module

end QOU.FluidDynamics.S3
