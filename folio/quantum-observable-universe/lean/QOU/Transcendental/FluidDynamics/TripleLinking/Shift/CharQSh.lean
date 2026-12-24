import QOU.Transcendental.FluidDynamics.TripleLinking.Shift.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Shift.UMapSh

/-!
# The cyclic permutation of the three coordinates: `charQ_sh`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Shift`.

Archimedean step: T2 `charQ_sh`

-- Ref: [dgkmsv2009] §2 (symmetry of the characteristic map).
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma charQ_sh (X Y Z : ℝ → S3) : (fun x => charQ X Y Z (sh x)) = charQ Y Z X := funext fun x => by
  show qI (charMap (X (x 2)) (Y (x 0)) (Z (x 1))) = qI (charMap (Y (x 0)) (Z (x 1)) (X (x 2)))
  rw [charMap_cyc (X (x 2)) (Y (x 0)) (Z (x 1))]

end QOU.TripleLinking
