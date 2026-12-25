import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle.Defs

/-!
# The degree of a map that commutes with a map into the 2-sphere: `volPull_cyc`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle`.

Archimedean step: T2 `volPull_cyc`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma volPull_cyc (f : E3 → ℍ[ℝ]) (i : Fin 3) (x : E3) : volPull f x = vol3 (logL f i x) (logL f (i + 1) x) (logL f (i + 2) x) := by
  fin_cases i
  · rfl
  · exact (vol3_cyc _ _ _).symm
  · exact ((vol3_cyc _ _ _).trans (vol3_cyc _ _ _)).symm.trans (by rfl)

end QOU.TripleLinking
