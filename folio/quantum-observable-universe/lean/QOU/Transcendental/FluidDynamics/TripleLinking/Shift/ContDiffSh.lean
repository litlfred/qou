import QOU.Transcendental.FluidDynamics.TripleLinking.Shift.Defs

/-!
# The cyclic permutation of the three coordinates: `contDiff_sh`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Shift`.

Archimedean step: T2 `contDiff_sh`

-- Ref: [dgkmsv2009] §2 (symmetry of the characteristic map).
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma contDiff_sh {n : WithTop ℕ∞} : ContDiff ℝ n sh := contDiff_pi.2 fun i => by
  first | exact contDiff_apply ℝ ℝ (i + 2) | (simp only [sh]; fun_prop) | fun_prop

end QOU.TripleLinking
