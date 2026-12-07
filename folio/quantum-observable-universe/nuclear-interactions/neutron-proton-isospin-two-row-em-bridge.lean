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
from [`QOU.Nuclear.NeutronProtonIsospinTwoRowBridge`](../lean/QOU/Nuclear/NeutronProtonIsospinTwoRowBridge.lean)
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

/-- **`prop:neutron-proton-isospin-two-row-em-bridge`, every claim of items 1–4.**
`prop_neutron_proton_isospin_two_row_em_bridge` (the library package) states a subset; this
theorem adds the remaining claims, each from its library lemma:
item 1 — all three word families agree at `h = 0` (`isospin_restoration_at_h_zero`) and each
`n − p` difference is `h • slope` (`universal_leading_slope_h_factorization`);
item 2 — `χ_{(2,1)}` is a cyclic trace (`chi21H_mulNF_comm`);
item 3 — the two one-row eleven-crossing differences (`four_q_mul_chi3_nuc11_diff`,
`four_q_pow5_mul_chi111_nuc11_diff`), the ordered `3/4` bound
(`c1_v3_flavour_cap_three_quarters_orderedRing`) and spectator cancellation
(`spectator_twoRow_cancels_in_kms_log_ratio`);
item 4 — total charges (`quarkPair_neutron_minus_proton_cleared`), the `ħc` cancellation
(`pion_compton_em_cancels_hc`) and the cleared sixth-power ratio
(`fcc_vs_pion_compton_sixth_power_cleared`). -/
theorem neutron_proton_isospin_two_row_em_bridge_full
    {R : Type*} [CommRing R] (q : Rˣ) (z sgn : R)
    (hz : ((q : R) ^ 2 + 1) * z = (q : R) ^ 3)
    {inv2 inv3 : R} (h2 : (2 : R) * inv2 = 1) (h3 : (3 : R) * inv3 = 1)
    (u v : Fin 6 → R)
    {K : Type*} [CommRing K] (L : Rˣ → K) (hL : ∀ x y : Rˣ, L (x * y) = L x + L y) (wTr : Rˣ)
    (f alpha qSplit : R) (cLen hc mPi : Rˣ)
    {piVal sqrt2 cFcc : R} (hsq2 : sqrt2 ^ 2 = 2) (hfcc : 32 * piVal * sqrt2 * cFcc ^ 3 = 81)
    {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    (qOrd : S) (hqOrd : (1 : S) ≤ qOrd) :
    let h : R := (q : R) - (↑q⁻¹ : R)
    let r : Rˣ := cLen * hc * mPi⁻¹
    -- the library package (items 1–4, partial)
    ((nuc11NeutronCoord (0 : R) 0 - nuc11ProtonCoord (0 : R) 0 = 0 ∧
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
      3 * (quarkSelfSqSum (2 * inv3) (-inv3) (-inv3) - quarkSelfSqSum (2 * inv3) (2 * inv3) (-inv3)) = -1)) ∧
    -- item 1, remaining claims
    (nuc9NeutronCoord (0 : R) 0 - nuc9ProtonCoord (0 : R) 0 = 0 ∧
      nuc11GroupedNeutronCoord (0 : R) 0 - nuc11GroupedProtonCoord (0 : R) 0 = 0 ∧
      deltaSCoord (0 : R) inv2 = 0 ∧
      ∃ (q9 q11 qGrp : R → Fin 6 → R),
        (∀ h : R, nuc9NeutronCoord h (-h * inv2) - nuc9ProtonCoord h (-h * inv2) = h • q9 h) ∧
        (∀ h : R, nuc11NeutronCoord h (-h * inv2) - nuc11ProtonCoord h (-h * inv2) = h • q11 h) ∧
        (∀ h : R, nuc11GroupedNeutronCoord h (-h * inv2) - nuc11GroupedProtonCoord h (-h * inv2) =
          h • qGrp h)) ∧
    -- item 2, cyclic trace
    chi21H h (mulNF h u v) = chi21H h (mulNF h v u) ∧
    -- item 3, remaining claims
    (4 * (q : R) * (chiNF (q : R) (nuc11NeutronCoord h (-h * inv2)) -
        chiNF (q : R) (nuc11ProtonCoord h (-h * inv2))) =
      -((q : R) ^ 2 - 1) * ((q : R) ^ 2 + 1) ^ 2 ∧
      4 * (q : R) ^ 5 * (chiNF (-(↑q⁻¹ : R)) (nuc11NeutronCoord h (-h * inv2)) -
        chiNF (-(↑q⁻¹ : R)) (nuc11ProtonCoord h (-h * inv2))) =
      -((q : R) ^ 2 - 1) * ((q : R) ^ 2 + 1) ^ 2 ∧
      4 * (-(qOrd + 1) * polyPV3 qOrd) ≤ 3 * (qOrd ^ 3 * (2 * qOrd - 1) * (qOrd ^ 2 + 1) ^ 3) ∧
      L (q * wTr) - L (q⁻¹ * wTr) = 2 * L q) ∧
    -- item 4, remaining claims
    (quarkTotCharge (2 * inv3) (2 * inv3) (-inv3) = 1 ∧
      quarkTotCharge (2 * inv3) (-inv3) (-inv3) = 0 ∧
      (quarkTotCharge (2 * inv3) (-inv3) (-inv3)) ^ 2 -
        (quarkTotCharge (2 * inv3) (2 * inv3) (-inv3)) ^ 2 = -1 ∧
      f * alpha * qSplit * (hc : R) * (↑r⁻¹ : R) =
        f * alpha * qSplit * (mPi : R) * (↑cLen⁻¹ : R) ∧
      2048 * piVal ^ 2 * cFcc ^ 6 = 6561) := by
  intro h r
  have hiso := isospin_restoration_at_h_zero (R := R) inv2
  obtain ⟨q9, q11, qGrp, h9, h11, hG, -, -, -⟩ := universal_leading_slope_h_factorization h2
  have hq := quarkPair_neutron_minus_proton_cleared h3
  exact ⟨neutron_proton_isospin_two_row_and_em_bridge_package q z sgn hz h2 h3 v,
    ⟨hiso.2.2.1, hiso.2.2.2.2.2.2.2.2.1, hiso.2.2.2.2.2.2.2.2.2, q9, q11, qGrp, h9, h11, hG⟩,
    chi21H_mulNF_comm h u v,
    ⟨four_q_mul_chi3_nuc11_diff q h2, four_q_pow5_mul_chi111_nuc11_diff q h2,
      c1_v3_flavour_cap_three_quarters_orderedRing hqOrd,
      (spectator_twoRow_cancels_in_kms_log_ratio L hL q wTr).1⟩,
    ⟨hq.1, hq.2.1, hq.2.2.1, pion_compton_em_cancels_hc f alpha qSplit cLen hc mPi,
      fcc_vs_pion_compton_sixth_power_cleared hsq2 hfcc⟩⟩

end QOU.Nuclear.NeutronProtonIsospinTwoRowEmBridgeBlock
