import QOU.Transcendental.FluidDynamics.TripleLinking.TorusDegree.Defs

/-!
# The degree of continuous maps of the 3-torus into the 3-sphere: `one`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.TorusDegree`.

Archimedean step: T2 `one`

-- Ref: [dgkmsv2009] §2; standard properties of the Brouwer degree.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma UMap.one : UMap fun _ => (1 : ℍ[ℝ]) := ⟨continuous_const, fun _ _ => rfl, fun _ => norm_one⟩

end QOU.TripleLinking
