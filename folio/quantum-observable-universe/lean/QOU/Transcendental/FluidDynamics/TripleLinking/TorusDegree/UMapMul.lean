import QOU.Transcendental.FluidDynamics.TripleLinking.TorusDegree.Defs

/-!
# The degree of continuous maps of the 3-torus into the 3-sphere: `mul`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.TorusDegree`.

Archimedean step: T2 `mul`

-- Ref: [dgkmsv2009] §2; standard properties of the Brouwer degree.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma UMap.mul {w w' : E3 → ℍ[ℝ]} (h : UMap w) (h' : UMap w') : UMap fun x => w x * w' x :=
  ⟨h.cont.mul h'.cont, fun x i => by simp only [h.per x i, h'.per x i], fun x => by rw [norm_mul, h.unit, h'.unit, one_mul]⟩

end QOU.TripleLinking
