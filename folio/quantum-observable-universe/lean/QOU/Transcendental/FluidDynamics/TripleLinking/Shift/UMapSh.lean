import QOU.Transcendental.FluidDynamics.TripleLinking.Shift.ContDiffSh
import QOU.Transcendental.FluidDynamics.TripleLinking.Shift.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Shift.IsPerSh

/-!
# The cyclic permutation of the three coordinates: `sh`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Shift`.

Archimedean step: T2 `sh`

-- Ref: [dgkmsv2009] §2 (symmetry of the characteristic map).
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma UMap.sh {w : E3 → ℍ[ℝ]} (h : UMap w) : UMap fun x => w (sh x) :=
  ⟨h.cont.comp (contDiff_sh (n := 0)).continuous, isPer_sh h.per, fun _ => h.unit _⟩

end QOU.TripleLinking
