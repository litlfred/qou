import QOU.Transcendental.FluidDynamics.TripleLinking.TorusDegree.Defs

/-!
# The degree of continuous maps of the 3-torus into the 3-sphere: `star`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.TorusDegree`.

Archimedean step: T2 `star`

-- Ref: [dgkmsv2009] §2; standard properties of the Brouwer degree.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma UMap.star {w : E3 → ℍ[ℝ]} (h : UMap w) : UMap fun x => star (w x) :=
  ⟨h.cont.star, fun x i => by simp only [h.per x i], fun x => by rw [norm_star, h.unit]⟩

end QOU.TripleLinking
