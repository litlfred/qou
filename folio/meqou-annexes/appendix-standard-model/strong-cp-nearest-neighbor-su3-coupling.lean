/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.StrongCPNearestNeighborSU3

set_option autoImplicit false

/-!
# Folio Block Lean Witness — `ident:strong-cp-nearest-neighbor-su3-coupling`

Links [`ident:strong-cp-nearest-neighbor-su3-coupling`](strong-cp-nearest-neighbor-su3-coupling.md)
to the Stage-`T2` zero-instance hypothesis carrier
[`QOU.StandardModel.StrongCPNearestNeighborSU3.StrongCPNearestNeighborSU3Class`](../../quantum-observable-universe/lean/QOU/StandardModel/StrongCPNearestNeighborSU3.lean)
together with its constructive `ℤ` non-vacuity witness (`0` global instances).

-- Ref: [leitner2026] ident:strong-cp-nearest-neighbor-su3-coupling — content block
-/

namespace QOU.StandardModel.StrongCPNearestNeighborSU3CouplingBlock

open QOU.StandardModel.StrongCPNearestNeighborSU3

/-- Re-exports the constructive `ℤ` consistency witness for `StrongCPNearestNeighborSU3Class`
without declaring any global instance. -/
theorem strong_cp_nearest_neighbor_su3_coupling_consistent_int :
    StrongCPNearestNeighborSU3Class ℤ 0 1 20
      ⟨0, 1⟩ ⟨1, 0⟩ ⟨0, 1⟩ ⟨1, 0⟩ ⟨2, 0⟩ ⟨3, 0⟩ ⟨2, 0⟩ ⟨3, 0⟩
      1 2 3 1 2 4 :=
  strongCPNearestNeighborSU3Class_consistent_int

end QOU.StandardModel.StrongCPNearestNeighborSU3CouplingBlock
