import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.StdWAddOne

/-!
# A path from `1` to `exp (-2π t i)` and the degree of the loop of rotations that it gives: `stdMap_per`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop`.

Archimedean step: T2 `stdMap_per`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma stdMap_per (j : Fin 3) : IsPer (stdMap j) := fun x i => by
  have a : Int.fract ((x + Pi.single i 1 : E3) 2) = Int.fract (x 2) := by
    rw [Pi.add_apply, Pi.single_apply]; split_ifs
    · exact Int.fract_add_one _
    · rw [add_zero]
  have b : ∀ u, stdW u ((x + Pi.single i 1 : E3) j) = stdW u (x j) := fun u => by
    rw [Pi.add_apply, Pi.single_apply]; split_ifs
    · exact stdW_add_one _ _
    · rw [add_zero]
  simp only [stdMap, a, b]

end QOU.TripleLinking
