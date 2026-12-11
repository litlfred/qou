/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.StandardModel.WeakDecayKMSPassivityAndCouplings

/-!
# Block Witness for `prop:weak-kms-passivity-and-neutron-lifetime`

Packages the four constructive items of `prop:weak-kms-passivity-and-neutron-lifetime` from
`QOU.StandardModel.WeakDecayKMSPassivityAndCouplings` over `[CommRing R]`, `[Field F]`, and
`[IsStrictOrderedRing R]` with zero `ℝ` imports.
-/

set_option autoImplicit false

namespace QOU.PredictedSpectra

open QOU.StandardModel

/-- Bundled theorem statement for `prop:weak-kms-passivity-and-neutron-lifetime`:
1. Exact division-free identity `[2]_q^2 - 1 = [3]_q` and reflection-depleted `g_A^{(0)}(q)` over
   `[CommRing R]` / `[Field F]`.
2. Cleared-denominator Cayley Cabibbo identity and exact unitarity `V_{ud}^2 + V_{us}^2 = 1` for
   positive units in strict ordered fields.
3. Pusz–Woronowicz KMS ground-state passivity `0 ≤ ∑ i, W i 0 * (E i - E 0)` and exact proton
   ground-state stability `groundDecayWidth E γ = 0`.
4. Conditional Fermi inverse-lifetime law derived from `NeutronLifetimeWeakBridgeClass`. -/
theorem weak_kms_passivity_and_neutron_lifetime
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    [DecidableRel ((· < ·) : R → R → Prop)]
    (qU : Rˣ) {m : ℕ} (E : Fin (m + 1) → R) (hord : Monotone E)
    (W : Fin (m + 1) → Fin (m + 1) → R) (hW : IsDoublyStochastic W)
    (γ : Fin (m + 1) → R)
    {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (p : K) (qK : Kˣ) (α_v m_e m_p phaseSpace radCorr hbar tau_n gamma_n : K)
    [ElectroweakVevFixedPointClassP p (qK : K) α_v]
    [NeutronLifetimeWeakBridgeClass K p qK α_v m_e m_p phaseSpace radCorr hbar tau_n gamma_n] :
    ((qTwoUnit qU) ^ 2 - 1 = qThreeUnit qU ∧
      3 * (spinFlavourAxialSum : R) * ((qTwoUnit qU) ^ 2 - 1) =
        5 * (spinFlavourNormSq : R) * qThreeUnit qU) ∧
    (0 < vUdSq qK ∧ vUdSq qK ≤ 1 ∧ vUdSq qK + vUsSq qK = 1) ∧
    (0 ≤ ∑ i : Fin (m + 1), W i 0 * (E i - E 0) ∧
      openDecayChannels E = ∅ ∧ groundDecayWidth E γ = 0) ∧
    (ewFixedPointCubicP p (qK : K) α_v = 0 ∧
      0 < gamma_n ∧ 0 < tau_n ∧
      tau_n * (α_v ^ 4 * m_e ^ 5 * vUdSq qK * (1 + 3 * (gAZero qK) ^ 2) * phaseSpace * radCorr) =
        4 * p ^ 3 * hbar * m_p ^ 4) := by
  have hqK_pos : 0 < (qK : K) :=
    NeutronLifetimeWeakBridgeClass.q_pos (K := K) (p := p) (q := qK)
      (α_v := α_v) (m_e := m_e) (m_p := m_p) (phaseSpace := phaseSpace) (radCorr := radCorr)
      (hbar := hbar) (tau_n := tau_n) (gamma_n := gamma_n)
  have hcab := cabibbo_cayley_ordered_unitarity qK hqK_pos
  have hpass := isPassive_groundState E hord W hW
  have hstab := proton_groundState_exact_stability E hord γ
  have htau :=
    neutron_lifetime_weak_bridge_derived p qK α_v m_e m_p phaseSpace radCorr hbar tau_n gamma_n
  exact ⟨⟨qTwoUnit_sq_sub_one qU, axial_reflection_depletion_cleared qU⟩,
    ⟨hcab.2.2.1, hcab.2.2.2.1, hcab.2.2.2.2⟩,
    ⟨hpass.1, hstab.1, hstab.2⟩,
    htau⟩

end QOU.PredictedSpectra
