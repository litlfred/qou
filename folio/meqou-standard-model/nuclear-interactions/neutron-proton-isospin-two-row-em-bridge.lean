/-
Copyright (c) 2026 Quantum Observable Universe. All rights reserved.
Licensed under CC BY 4.0.
-/
import QOU.Nuclear.NeutronProtonIsospinTwoRowBridge

set_option autoImplicit false

/-!
# Sibling Lean Witness for `prop:neutron-proton-isospin-two-row-em-bridge`

Re-exports the bundled `[CommRing R]` theorem statement for
[`prop:neutron-proton-isospin-two-row-em-bridge`](neutron-proton-isospin-two-row-em-bridge.md)
from [`QOU.Nuclear.NeutronProtonIsospinTwoRowBridge`](../../quantum-observable-universe/lean/QOU/Nuclear/NeutronProtonIsospinTwoRowBridge.lean)
with zero transcendental imports.

-- Ref: [leitner2026] prop:neutron-proton-isospin-two-row-em-bridge — content block
-/

namespace QOU.Nuclear.NeutronProtonIsospinTwoRowEmBridgeBlock

open QOU.Machinery.H3
open QOU.Nuclear.NeutronProtonIsospinTwoRowBridge

/-- Bundled `[CommRing R]` witness for `prop:neutron-proton-isospin-two-row-em-bridge`. -/
theorem prop_neutron_proton_isospin_two_row_em_bridge
    {R : Type*} [CommRing R] (q : Rˣ) (z sgn : R)
    (hz : ((q : R) ^ 2 + 1) * z = (q : R) ^ 3)
    {inv2 inv3 : R} (h2 : (2 : R) * inv2 = 1) (h3 : (3 : R) * inv3 = 1)
    (v : Fin 6 → R) :
    let h : R := (q : R) - (↑q⁻¹ : R)
    (nuc11NeutronCoord (0 : R) 0 - nuc11ProtonCoord (0 : R) 0 = 0 ∧
      chi21H h (deltaSCoord h inv2) = 0) ∧
    (((q : R) ^ 2 + 1) ^ 2 * trM z h v =
        ((q : R) ^ 4 + 1) * chiNF (q : R) v + (q : R) ^ 2 * chi21H h v ∧
      ((q : R) ^ 2 + 1) ^ 2 * ((q : R) ^ 4 + (q : R) ^ 2 + 1) * trM z h v +
          sgn * ((q : R) ^ 2 + 1) * (q : R) ^ 3 * chiNF (-(↑q⁻¹ : R)) v =
        ((q : R) ^ 4 + 1) * ((q : R) ^ 4 + (q : R) ^ 2 + 1) * chiNF (q : R) v +
        (q : R) ^ 2 * ((q : R) ^ 4 + (q : R) ^ 2 + 1) * chi21H h v +
        sgn * ((q : R) ^ 2 + 1) * chi111Scaled (q : R) v) ∧
    (4 * (chi21H h (nuc11NeutronCoord h (-h * inv2)) -
        chi21H h (nuc11ProtonCoord h (-h * inv2))) =
        h * (h ^ 2 + 2) * (2 * h ^ 6 + 7 * h ^ 4 + 3 * h ^ 2 - 1) ∧
      (q : R) ^ 6 * (chiNF (q : R) (borromeanV3Coord h) + chi21H h (borromeanV3Coord h)) =
        -polyPV3 (q : R)) ∧
    (3 * (quarkPairSum (2 * inv3) (-inv3) (-inv3) - quarkPairSum (2 * inv3) (2 * inv3) (-inv3)) = -1 ∧
      3 * (quarkSelfSqSum (2 * inv3) (-inv3) (-inv3) - quarkSelfSqSum (2 * inv3) (2 * inv3) (-inv3)) = -1) :=
  neutron_proton_isospin_two_row_and_em_bridge_package q z sgn hz h2 h3 v

end QOU.Nuclear.NeutronProtonIsospinTwoRowEmBridgeBlock
