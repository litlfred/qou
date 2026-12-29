/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.CkmCyclicSelectionRuleTexture
import QOU.StandardModel.HyperchargeSignIsBringOrientation
import QOU.StandardModel.CkmVacuumMirrorDeck
import QOU.StandardModel.CkmMirrorNullLine

set_option autoImplicit false

/-!
# Folio block Lean companion — `conj:ckm-hodge-dual-coupling`

The conjecture (restated on the owner card of 2026-12-29 08:10:20Z, "Lean + audit PR, drop clause")
is the zero-instance class
`QOU.StandardModel.CkmMirrorNullLine.VacuumOrientationReversalPremise`: the up/down flip `X` of the
rank-two fibre `τ(V)` carries the vacuum algebra `Vac(V) = R⟨τ(V)⟩/(τ(coev))` onto its orientation
reversal (`Xᵀ E_s X = μ E_sᵀ`, `μ ≠ 0`) at `0 < s ≠ 1`. No holomorphy is asked. The earlier, stronger
forms are `VacuumMirrorCouplingPremise` (the same with `X J = J X`), which for such `s` is equivalent to
`OrientationOddFlipPremise` (`σ X σ = -X` on the `S₅`-multiplicity plane of `H¹(Bring; ℝ)`, holomorphic).
This file bundles the stronger forms with their consequences, the conjecture as stated and its phase
shape, and the corpus fact that the weak-strand swap `(34)` is paired with the orientation reversal `c`
(`prop:hypercharge-sign-is-bring-orientation`). No instance is provided, no proof holes.

-- Ref: [farkas-kra1992] Hodge star on `H¹` of a compact Riemann surface
-- Ref: [braden-disney-hogg-2022] Bring's curve, its automorphisms and real structure
-- Ref: [leitner2026] conj:ckm-hodge-dual-coupling — content block
-/

namespace QOU.StandardModel.CkmHodgeDualCouplingBlock

open QOU.StandardModel.ComplexSkewCayleyJarlskog
open QOU.StandardModel.CkmCyclicSelectionRuleTexture

/-- **The earlier, holomorphic form of the conjecture and what it gives.** (1) The orientation-odd flip premise is equivalent to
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

/-- **Bridge 2 (owner card 2026-12-19 01:38Z) and the deck.** On the rank-two plane:
(1) the transcribed cup is the intersection form `E_1` with the `σ₀`-even line weighted by `s`,
`2 E_s = E_1 P_s`; (2) `J` exchanges the weights, `J P_s = s P_{s⁻¹} J`; (3) a congruence of `E_s`
onto a multiple of `E_1` has `(1 - s)² (det X)² = 0`, so the intersection form is the cup only at
`q = 1`; (4) the orientation reversal is the deck, `E_sᵀ = -s E_{s⁻¹}`, and `r J` pulls `E_s` back to
`s r² E_{s⁻¹}`. -/
theorem conj_ckm_hodge_dual_coupling_bridge_two {R : Type*} [CommRing R] (s u r c : R)
    (hus : u * s = 1) (X : PlaneEndo R) :
    PlaneEndo.smul 2 (PlaneEndo.vacuumE s) =
        PlaneEndo.comp (PlaneEndo.vacuumE 1) (CkmVacuumMirrorDeck.cupWeight s) ∧
    PlaneEndo.comp PlaneEndo.hodgeJ (CkmVacuumMirrorDeck.cupWeight s) =
        PlaneEndo.comp (PlaneEndo.smul s (CkmVacuumMirrorDeck.cupWeight u)) PlaneEndo.hodgeJ ∧
    (PlaneEndo.pullback X (PlaneEndo.vacuumE s) = PlaneEndo.smul c (PlaneEndo.vacuumE 1) →
        (1 - s) ^ 2 * CkmVacuumMirrorDeck.det X ^ 2 = 0) ∧
    PlaneEndo.transpose (PlaneEndo.vacuumE s) = PlaneEndo.smul (-s) (PlaneEndo.vacuumE u) ∧
    PlaneEndo.pullback (PlaneEndo.multJ r) (PlaneEndo.vacuumE s) =
        PlaneEndo.smul (s * (r * r)) (PlaneEndo.vacuumE u) :=
  ⟨CkmVacuumMirrorDeck.two_vacuumE_eq_cup_weight s,
    CkmVacuumMirrorDeck.hodgeJ_conj_weight s u hus,
    CkmVacuumMirrorDeck.deformed_cup_not_congruent_to_intersection s c X,
    CkmVacuumMirrorDeck.transpose_vacuumE_eq s u hus,
    CkmVacuumMirrorDeck.multJ_pulls_to_deck s u r hus⟩

/-- **The premise as stated (no holomorphy) and what it gives** (owner card 2026-12-29). The block's
premise is `VacuumOrientationReversalPremise`, and it gives the CKM phase shape. That the earlier
premise implies it, that it is strictly weaker, that the flip is antidiagonal and that the cup's null
lines are the axes are proved in `QOU.StandardModel.CkmMirrorNullLine`. -/
theorem conj_ckm_hodge_dual_coupling_orientation_reversal {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (s : R) (X : PlaneEndo R) (cu12 cu23 yd12 yd23 phid : R)
    (w12 w23 z12 z23 : CkmGauss R)
    [CkmMirrorNullLine.VacuumOrientationReversalPremise s X cu12 cu23 yd12 yd23 phid
      w12 w23 z12 z23] :
    X.e11 = 0 ∧
    w12 = ⟨0, X.e21 * cu12 * phid⟩ ∧ 0 < X.e21 * cu12 * phid ∧
    w23 = ⟨0, X.e21 * cu23 * phid⟩ ∧
    z12 = ⟨yd12 * phid, 0⟩ ∧ 0 < yd12 * phid ∧
    z23 = ⟨yd23 * phid, 0⟩ ∧ 0 < yd23 * phid :=
  CkmMirrorNullLine.vacuum_orientation_reversal_gives_phase_shape s X cu12 cu23 yd12 yd23 phid
    w12 w23 z12 z23


end QOU.StandardModel.CkmHodgeDualCouplingBlock
