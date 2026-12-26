import QOU.Transcendental.FluidDynamics.TripleLinking.TorusSlices.Defs

/-!
# Degrees of continuous maps of the 3-torus into the 2-sphere on the coordinate tori: `continuous_expMap`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.TorusSlices`.

Archimedean step: T2 `continuous_expMap`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma continuous_expMap (a : Fin 3 → ℤ) {Y : Type*} [TopologicalSpace Y] {x : Y → E3} {G : Y → ℍ[ℝ]} (hx : Continuous x) (hG : Continuous G) :
    Continuous fun y => circ (cos (linAng a (x y))) (sin (linAng a (x y))) (G y) := by
  have c := (contDiff_linAng a).continuous.comp hx
  exact ((continuous_cos.comp c).smul continuous_const).add ((continuous_sin.comp c).smul hG)

end QOU.TripleLinking
