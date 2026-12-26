import QOU.Transcendental.FluidDynamics.TripleLinking.Shift.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Shift.ShAddSingle

/-!
# The cyclic permutation of the three coordinates: `isPer_sh`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Shift`.

Archimedean step: T2 `isPer_sh`

-- Ref: [dgkmsv2009] §2 (symmetry of the characteristic map).
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma isPer_sh {A : Type*} {G : E3 → A} (h : IsPer G) : IsPer fun x => G (sh x) := fun x i => by
  simp only [sh_add_single]; exact h _ _

end QOU.TripleLinking
