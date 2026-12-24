import QOU.Transcendental.FluidDynamics.TripleLinking.Twist

/-!
# The cyclic permutation of the three coordinates: definitions

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Shift`.

-- Ref: [dgkmsv2009] §2 (symmetry of the characteristic map).
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- The cyclic permutation of the coordinates. -/
def sh (x : E3) : E3 := fun i => x (i + 2)

end QOU.TripleLinking
