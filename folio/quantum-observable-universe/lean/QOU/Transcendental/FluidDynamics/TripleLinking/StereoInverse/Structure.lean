import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse.NormUnstV

/-!
# The inverse of the stereographic projection from a point of the 3-sphere: structure

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse`.

-- Ref: [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

/-- The inverse of the stereographic projection from `p`. -/
noncomputable def unst (p : S3) (y : E3) : S3 := ⟨unstV p.v y, norm_unstV p y⟩

/-- The formula for the stereographic projection on vectors. -/
noncomputable def stereoExt (p : E4) (x : E4) : E3 := fun i => comp (-p) x i / (1 - inner ℝ p x)

end QOU.TripleLinking
