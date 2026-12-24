/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.CkmCyclicSelectionRuleTexture
import QOU.StandardModel.HyperchargeSignIsBringOrientation

set_option autoImplicit false

/-!
# Folio block Lean companion — `conj:ckm-hodge-dual-coupling`

The conjecture (restated on the owner card of 2026-12-18 20:56:57Z, "Restate over the vacuum ring")
is the zero-instance class
`QOU.StandardModel.CkmCyclicSelectionRuleTexture.VacuumMirrorCouplingPremise`: the up/down flip `X`
is a holomorphic map of the rank-two fibre `τ(V)` that carries the vacuum algebra
`Vac(V) = R⟨τ(V)⟩/(τ(coev))` onto its orientation reversal (`Xᵀ E_s X = μ E_sᵀ`), at `0 < s ≠ 1`
(`q ≠ ±1`). For such `s` it is equivalent to the earlier premise `OrientationOddFlipPremise`
(`σ X σ = -X` on the `S₅`-multiplicity plane of `H¹(Bring; ℝ)`), with the real structure `σ` an
explicit field (the interpretation step identifying `τ(V)` with that plane). This file bundles
that equivalence, the CP-odd and Hodge-dual forms, the consequences, and the corpus fact that the
weak-strand swap `(34)` is paired with the orientation reversal `c`
(`prop:hypercharge-sign-is-bring-orientation`). No instance is provided, no proof holes.

-- Ref: [farkas-kra1992] Hodge star on `H¹` of a compact Riemann surface
-- Ref: [leitner2026] conj:ckm-hodge-dual-coupling — content block
-/

namespace QOU.StandardModel.CkmHodgeDualCouplingBlock

open QOU.StandardModel.ComplexSkewCayleyJarlskog
open QOU.StandardModel.CkmCyclicSelectionRuleTexture

/-- **The conjecture and what it gives.** (1) The orientation-odd flip premise is equivalent to
the CP-odd coupling map with the same data, and some CP-odd map exists iff some Hodge-dual bridge
exists. (2) If it holds, `X = r J`, the up steps are `i a_u`, `i c_u` with `a_u > 0`, and the down
steps are positive reals. (3) Unconditionally, real couplings in both sectors give a vanishing
plaquette, and reversing the orientation bit (`i ↦ -i` on the up steps) negates it. -/
theorem conj_ckm_hodge_dual_coupling_consequences {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (a b : R) (X : PlaneEndo R) (cu12 cu23 yd12 yd23 phid : R)
    (w12 w23 z12 z23 : CkmGauss R)
    [inst : OrientationOddFlipPremise a b X cu12 cu23 yd12 yd23 phid w12 w23 z12 z23] :
    CpOddHolomorphicCouplingMap a b X cu12 cu23 yd12 yd23 phid w12 w23 z12 z23 ∧
    ((∃ (a' b' : R) (X' : PlaneEndo R) (cu12' cu23' : R),
        CpOddHolomorphicCouplingMap a' b' X' cu12' cu23' yd12 yd23 phid w12 w23 z12 z23) ↔
      (∃ yu12 yu23 : R, HodgeDualSpurionBridge yu12 yu23 yd12 yd23 phid w12 w23 z12 z23)) ∧
    (X = PlaneEndo.multJ X.e21 ∧
      w12 = ⟨0, X.e21 * cu12 * phid⟩ ∧ 0 < X.e21 * cu12 * phid ∧
      w23 = ⟨0, X.e21 * cu23 * phid⟩ ∧
      z12 = ⟨yd12 * phid, 0⟩ ∧ 0 < yd12 * phid ∧
      z23 = ⟨yd23 * phid, 0⟩ ∧ 0 < yd23 * phid) ∧
    jarlskogPlaquette1122 (ckmTwoSectorNumer ⟨cu12 * phid, 0⟩ ⟨cu23 * phid, 0⟩
      ⟨yd12 * phid, 0⟩ ⟨yd23 * phid, 0⟩) = 0 ∧
    jarlskogPlaquette1122 (ckmTwoSectorNumer ⟨0, -(X.e21 * cu12 * phid)⟩
      ⟨0, -(X.e21 * cu23 * phid)⟩ ⟨yd12 * phid, 0⟩ ⟨yd23 * phid, 0⟩) =
      - jarlskogPlaquette1122 (ckmTwoSectorNumer ⟨0, X.e21 * cu12 * phid⟩
        ⟨0, X.e21 * cu23 * phid⟩ ⟨yd12 * phid, 0⟩ ⟨yd23 * phid, 0⟩) :=
  ⟨(orientationOddFlip_iff_cpOddCouplingMap a b X cu12 cu23 yd12 yd23 phid w12 w23 z12 z23).1
      inst,
    cpOddCouplingMap_iff_hodgeDualSpurionBridge yd12 yd23 phid w12 w23 z12 z23,
    orientation_odd_flip_gives_phase_shape a b X cu12 cu23 yd12 yd23 phid w12 w23 z12 z23,
    real_spurions_no_cp _ _ _ _,
    plaquette_odd_under_orientation_flip _ _ _ _⟩

/-- **The vacuum-algebra premise and what it gives.** At `0 < s ≠ 1`, `VacuumMirrorCouplingPremise`
implies `OrientationOddFlipPremise` (and conversely), so `X = r J`, the up steps are `i a_u`, `i c_u`
with `a_u > 0`, and the down steps are positive reals. -/
theorem conj_ckm_hodge_dual_coupling_vacuum_algebra {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (s a b : R) (X : PlaneEndo R) (cu12 cu23 yd12 yd23 phid : R)
    (w12 w23 z12 z23 : CkmGauss R)
    [inst : VacuumMirrorCouplingPremise s a b X cu12 cu23 yd12 yd23 phid w12 w23 z12 z23] :
    OrientationOddFlipPremise a b X cu12 cu23 yd12 yd23 phid w12 w23 z12 z23 ∧
    (X = PlaneEndo.multJ X.e21 ∧
      w12 = ⟨0, X.e21 * cu12 * phid⟩ ∧ 0 < X.e21 * cu12 * phid ∧
      w23 = ⟨0, X.e21 * cu23 * phid⟩ ∧
      z12 = ⟨yd12 * phid, 0⟩ ∧ 0 < yd12 * phid ∧
      z23 = ⟨yd23 * phid, 0⟩ ∧ 0 < yd23 * phid) ∧
    (∀ s' : R, 0 < s' ∧ s' ≠ 1 →
      OrientationOddFlipPremise a b X cu12 cu23 yd12 yd23 phid w12 w23 z12 z23 →
      VacuumMirrorCouplingPremise s' a b X cu12 cu23 yd12 yd23 phid w12 w23 z12 z23) :=
  ⟨vacuumMirrorCoupling_gives_orientationOddFlip s a b X cu12 cu23 yd12 yd23 phid w12 w23 z12 z23,
    vacuum_mirror_coupling_gives_phase_shape s a b X cu12 cu23 yd12 yd23 phid w12 w23 z12 z23,
    fun s' hs' h => orientationOddFlip_gives_vacuumMirrorCoupling s' a b hs' X cu12 cu23 yd12 yd23
      phid w12 w23 z12 z23 (h := h)⟩

open Equiv QOU.StandardModel.BringOrientation QOU.StandardModel.BringTwist in
/-- **The up/down swap is paired with the orientation reversal (corpus fact).** The weak-strand
swap `(34)` is an odd permutation; in the reflection-odd copy of `H¹` it fixes the hypercharge
vector `Y` together with `c` and sends it to `-Y` without `c`
(`minus_copy_restores_colour_isospin`, `minus_copy_odd_flips`). So as an isometry of Bring's
surface the up/down flip reverses orientation. That the coupling map transforms by this
character is the conjecture, not this theorem. -/
theorem weak_swap_is_orientation_paired :
    Perm.sign (swap (3 : Fin 5) 4) = -1 ∧
    act (-1) (swap 3 4) true Y = Y ∧ act (-1) (swap 3 4) false Y = -Y :=
  ⟨by decide, minus_copy_restores_colour_isospin.2.1, minus_copy_odd_flips.2⟩

end QOU.StandardModel.CkmHodgeDualCouplingBlock
