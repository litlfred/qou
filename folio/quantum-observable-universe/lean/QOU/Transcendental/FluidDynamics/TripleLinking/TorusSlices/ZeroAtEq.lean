import QOU.Transcendental.FluidDynamics.TripleLinking.TorusSlices.Defs

/-!
# Degrees of continuous maps of the 3-torus into the 2-sphere on the coordinate tori: `zeroAt_eq`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.TorusSlices`.

Archimedean step: T2 `zeroAt_eq`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma zeroAt_eq (i : Fin 3) (x : E3) : zeroAt i x = x - x i • (Pi.single i 1 : E3) := by
  ext j
  rcases eq_or_ne j i with rfl | h
  · simp [zeroAt]
  · simp [zeroAt, h]

end QOU.TripleLinking
