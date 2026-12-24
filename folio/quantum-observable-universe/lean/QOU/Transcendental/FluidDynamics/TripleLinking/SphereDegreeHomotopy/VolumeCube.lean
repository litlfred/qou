import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeHomotopy.Defs

/-!
# The degree of maps into the 3-sphere is a homotopy invariant: `volume_cube`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeHomotopy`.

Archimedean step: T2 `volume_cube`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma volume_cube : volume (Icc (0 : E3) 1) = 1 := by
  rw [Real.volume_Icc_pi]; simp

end QOU.TripleLinking
