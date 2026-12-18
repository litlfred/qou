/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.CkmCyclicSelectionRuleTexture

set_option autoImplicit false

/-!
# Folio block Lean companion — `conj:ckm-hodge-dual-coupling`

The conjecture (restated on the owner card of 2026-12-18 19:31Z) is the zero-instance class
`QOU.StandardModel.CkmCyclicSelectionRuleTexture.CpOddHolomorphicCouplingMap`: the map from the
down coupling to the up coupling is an endomorphism of the `S₅`-multiplicity plane of
`H¹(Bring; ℝ)` that commutes with the Hodge star `J`, anticommutes with the real structure, and is
non-zero. This file bundles its equivalence with the Hodge-dual form `HodgeDualSpurionBridge` and
its consequences, with the class as an explicit instance hypothesis. No instance is provided, no
proof holes.

-- Ref: [farkas-kra1992] Hodge star on `H¹` of a compact Riemann surface
-- Ref: [leitner2026] conj:ckm-hodge-dual-coupling — content block
-/

namespace QOU.StandardModel.CkmHodgeDualCouplingBlock

open QOU.StandardModel.ComplexSkewCayleyJarlskog
open QOU.StandardModel.CkmCyclicSelectionRuleTexture

/-- **The conjecture and what it gives.** (1) A CP-odd holomorphic coupling map exists iff a
Hodge-dual bridge exists. (2) If it holds, the up steps are `i a_u`, `i c_u` with `a_u > 0` and the
down steps are positive reals. (3) Unconditionally, real couplings in both sectors (the CP-even
branch) give a vanishing Jarlskog plaquette. -/
theorem conj_ckm_hodge_dual_coupling_consequences {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (a b : R) (X : PlaneEndo R) (cu12 cu23 yd12 yd23 phid : R)
    (w12 w23 z12 z23 : CkmGauss R)
    [CpOddHolomorphicCouplingMap a b X cu12 cu23 yd12 yd23 phid w12 w23 z12 z23] :
    ((∃ (a' b' : R) (X' : PlaneEndo R) (cu12' cu23' : R),
        CpOddHolomorphicCouplingMap a' b' X' cu12' cu23' yd12 yd23 phid w12 w23 z12 z23) ↔
      (∃ yu12 yu23 : R, HodgeDualSpurionBridge yu12 yu23 yd12 yd23 phid w12 w23 z12 z23)) ∧
    (w12 = ⟨0, X.e21 * cu12 * phid⟩ ∧ 0 < X.e21 * cu12 * phid ∧
      w23 = ⟨0, X.e21 * cu23 * phid⟩ ∧
      z12 = ⟨yd12 * phid, 0⟩ ∧ 0 < yd12 * phid ∧
      z23 = ⟨yd23 * phid, 0⟩ ∧ 0 < yd23 * phid) ∧
    jarlskogPlaquette1122 (ckmTwoSectorNumer ⟨cu12 * phid, 0⟩ ⟨cu23 * phid, 0⟩
      ⟨yd12 * phid, 0⟩ ⟨yd23 * phid, 0⟩) = 0 :=
  ⟨cpOddCouplingMap_iff_hodgeDualSpurionBridge yd12 yd23 phid w12 w23 z12 z23,
    cp_odd_coupling_map_gives_phase_shape a b X cu12 cu23 yd12 yd23 phid w12 w23 z12 z23,
    real_spurions_no_cp _ _ _ _⟩

end QOU.StandardModel.CkmHodgeDualCouplingBlock
