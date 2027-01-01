import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Identities.Defs

/-!
# The kernel of the Biot–Savart integral on the 3-sphere: the pointwise identities: `hasDerivAt_kQ`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Identities`.

Archimedean step: T2 `hasDerivAt_kQ`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6 (Key Lemma).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

lemma hasDerivAt_kQ {c : ℝ} (hc : c < 1) : HasDerivAt kQ (2 * kP c + c * kP' c) c := by
  refine (((hasDerivAt_id c).mul (hasDerivAt_kP hc)).add (hasDerivAt_kJ hc)).congr_deriv ?_
  simp only [id]; ring

end QOU.FluidDynamics.S3
