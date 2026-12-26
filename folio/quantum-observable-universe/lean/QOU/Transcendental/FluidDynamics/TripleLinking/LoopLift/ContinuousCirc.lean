import QOU.Transcendental.FluidDynamics.TripleLinking.LoopLift.Defs

/-!
# Lifts of families of loops in the complement of two curves: `continuous_circ`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LoopLift`.

Archimedean step: T2 `continuous_circ`

-- Ref: [dgkmsv2009] §3 and §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma continuous_circ {A : Type*} [TopologicalSpace A] {θ : A → ℝ} {g : A → ℍ[ℝ]} (h : Continuous θ) (hg : Continuous g) :
    Continuous fun a => circ (cos (θ a)) (sin (θ a)) (g a) :=
  ((continuous_cos.comp h).smul continuous_const).add ((continuous_sin.comp h).smul hg)

end QOU.TripleLinking
