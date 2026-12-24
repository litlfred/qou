import QOU.Transcendental.FluidDynamics.TripleLinking.Shift.Defs

/-!
# The cyclic permutation of the three coordinates: `sh_add_single`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Shift`.

Archimedean step: T2 `sh_add_single`

-- Ref: [dgkmsv2009] §2 (symmetry of the characteristic map).
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma sh_add_single (x : E3) (i : Fin 3) : sh (x + Pi.single i 1) = sh x + Pi.single (i + 1) 1 := by
  ext j; fin_cases i <;> fin_cases j <;> simp [sh]

end QOU.TripleLinking
