/-
Copyright (c) 2026 Quantum Observable Universe. All rights reserved.
Licensed under CC BY 4.0.
-/
import QOU.Nuclear.NeutronProtonIsospinTwoRowBridge

set_option autoImplicit false

/-!
# Proof Witness for `prf:neutron-proton-isospin-two-row-em-bridge`

Packages the auxiliary step-by-step lemmas invoked in
[`prf:neutron-proton-isospin-two-row-em-bridge`](neutron-proton-isospin-two-row-em-bridge-proof.md)
from [`QOU.Nuclear.NeutronProtonIsospinTwoRowBridge`](../../quantum-observable-universe/lean/QOU/Nuclear/NeutronProtonIsospinTwoRowBridge.lean)
with zero transcendental imports.

-- Ref: [leitner2026] prf:neutron-proton-isospin-two-row-em-bridge — proof block
-/

namespace QOU.Nuclear.NeutronProtonIsospinTwoRowEmBridgeProofBlock

open QOU.Machinery.H3
open QOU.Nuclear.NeutronProtonIsospinTwoRowBridge

/-- Step-by-step auxiliary witness bundle for `prf:neutron-proton-isospin-two-row-em-bridge`. -/
theorem prf_neutron_proton_isospin_two_row_em_bridge_steps
    {R : Type*} [CommRing R] (q : Rˣ)
    {inv2 : R} (h2 : (2 : R) * inv2 = 1)
    (u v : Fin 6 → R)
    (f alpha qSplit : R) (cLen hc mPi : Rˣ)
    {piVal sqrt2 cFcc : R} (hsq2 : sqrt2 ^ 2 = 2)
    (hfcc : 32 * piVal * sqrt2 * cFcc ^ 3 = 81)
    {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    (qOrd : S) (hqOrd : (1 : S) ≤ qOrd) :
    let h : R := (q : R) - (↑q⁻¹ : R)
    let r : Rˣ := cLen * hc * mPi⁻¹
    chi21H h (mulNF h u v) = chi21H h (mulNF h v u) ∧
    4 * (q : R) * (chiNF (q : R) (nuc11NeutronCoord h (-h * inv2)) -
        chiNF (q : R) (nuc11ProtonCoord h (-h * inv2))) =
      -((q : R) ^ 2 - 1) * ((q : R) ^ 2 + 1) ^ 2 ∧
    4 * (q : R) ^ 5 * (chiNF (-(↑q⁻¹ : R)) (nuc11NeutronCoord h (-h * inv2)) -
        chiNF (-(↑q⁻¹ : R)) (nuc11ProtonCoord h (-h * inv2))) =
      -((q : R) ^ 2 - 1) * ((q : R) ^ 2 + 1) ^ 2 ∧
    4 * (-(qOrd + 1) * polyPV3 qOrd) ≤ 3 * (qOrd ^ 3 * (2 * qOrd - 1) * (qOrd ^ 2 + 1) ^ 3) ∧
    f * alpha * qSplit * (hc : R) * (↑r⁻¹ : R) =
      f * alpha * qSplit * (mPi : R) * (↑cLen⁻¹ : R) ∧
    2048 * piVal ^ 2 * cFcc ^ 6 = 6561 :=
  ⟨chi21H_mulNF_comm ((q : R) - (↑q⁻¹ : R)) u v,
   four_q_mul_chi3_nuc11_diff q h2,
   four_q_pow5_mul_chi111_nuc11_diff q h2,
   c1_v3_flavour_cap_three_quarters_orderedRing hqOrd,
   pion_compton_em_cancels_hc f alpha qSplit cLen hc mPi,
   fcc_vs_pion_compton_sixth_power_cleared hsq2 hfcc⟩

end QOU.Nuclear.NeutronProtonIsospinTwoRowEmBridgeProofBlock
