/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.CkmCyclicSelectionRuleTexture

set_option autoImplicit false

/-!
# Folio block Lean companion — `conj:ckm-hodge-dual-coupling`

The conjecture is the zero-instance class
`QOU.StandardModel.CkmCyclicSelectionRuleTexture.HodgeDualSpurionBridge`: each sector's hops are
real Clebsch coefficients times one sector coupling, the down coupling is real and positive, and
the up coupling is the Hodge dual of the down coupling (its `H^{1,0}` component is `i φ_d`).
This file bundles what the class implies, with the class as an explicit instance hypothesis
(a dependent statement; no instance is provided, no proof holes).

-- Ref: [farkas-kra1992] Hodge star on `H¹` of a compact Riemann surface
-- Ref: [leitner2026] conj:ckm-hodge-dual-coupling — content block
-/

namespace QOU.StandardModel.CkmHodgeDualCouplingBlock

open QOU.StandardModel.ComplexSkewCayleyJarlskog
open QOU.StandardModel.CkmCyclicSelectionRuleTexture

/-- **If the Hodge-dual coupling holds**, the up steps are `i a_u`, `i c_u` with `a_u > 0`, the
down steps are positive reals; and, unconditionally, real couplings in both sectors give a
vanishing Jarlskog plaquette, so the CP violation of this route is the Hodge `i`. -/
theorem conj_ckm_hodge_dual_coupling_consequences {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (yu12 yu23 yd12 yd23 phid : R) (w12 w23 z12 z23 : CkmGauss R)
    [HodgeDualSpurionBridge yu12 yu23 yd12 yd23 phid w12 w23 z12 z23] :
    (w12 = ⟨0, yu12 * phid⟩ ∧ 0 < yu12 * phid ∧ w23 = ⟨0, yu23 * phid⟩ ∧
      z12 = ⟨yd12 * phid, 0⟩ ∧ 0 < yd12 * phid ∧
      z23 = ⟨yd23 * phid, 0⟩ ∧ 0 < yd23 * phid) ∧
    jarlskogPlaquette1122 (ckmTwoSectorNumer ⟨yu12 * phid, 0⟩ ⟨yu23 * phid, 0⟩
      ⟨yd12 * phid, 0⟩ ⟨yd23 * phid, 0⟩) = 0 :=
  ⟨hodge_dual_spurion_gives_phase_shape yu12 yu23 yd12 yd23 phid w12 w23 z12 z23,
    real_spurions_no_cp _ _ _ _⟩

end QOU.StandardModel.CkmHodgeDualCouplingBlock
