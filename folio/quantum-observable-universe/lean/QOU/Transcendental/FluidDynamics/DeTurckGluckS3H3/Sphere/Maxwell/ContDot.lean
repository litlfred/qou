import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell.Defs

/-!
# Properties of the Biot–Savart integral on the 3-sphere: `cont_dot`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell`.

Archimedean step: T3 `cont_dot`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {V : S3 → T3}

lemma cont_dot {f g : S3 → T3} (hf : Continuous f) (hg : Continuous g) : Continuous fun z => (inner ℝ (f z) (g z) : ℝ) := hf.inner hg

end QOU.FluidDynamics.S3
