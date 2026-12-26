import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.ContDiffStdMap
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.Defs

/-!
# A path from `1` to `exp (-2π t i)` and the degree of the loop of rotations that it gives: `pDer_stdMap_ne`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop`.

Archimedean step: T2 `pDer_stdMap_ne`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma pDer_stdMap_ne {i j : Fin 3} (hi : i ≠ 2) (hj : i ≠ j) (x : E3) : pDer (stdMap j) i x = 0 := by
  have e : (fun y => stdMap j (zeroAt i y)) = stdMap j := funext fun y => by
    simp only [stdMap, zeroAt, Function.update_of_ne hi.symm, Function.update_of_ne hj.symm]
  have := pDer_zeroAt (contDiff_stdMap j) i i x
  rwa [e, if_pos rfl] at this

end QOU.TripleLinking
