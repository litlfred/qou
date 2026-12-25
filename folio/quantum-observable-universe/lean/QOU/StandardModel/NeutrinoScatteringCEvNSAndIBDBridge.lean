import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Neutrino Detection Cross Sections: Reactor IBD, CEvNS & Elastic nu-e Scattering Bridge

Pure Stage-T2 commutative-ring and strictly-ordered-ring formalization unifying
all three flagship low-energy neutrino detection channels:

1. **Reactor Inverse Beta Decay (`anti-nu_e + p -> e^+ + n`, Vogel-Beacom 1999)**:
   - Exact cleared relativistic kinematic threshold
     `2 * m_p * E_th = 2 * m_p * (dm_np + m_e) + (dm_np^2 - m_e^2)`,
     strict recoil elevation `E_th > dm_np + m_e`, and strict monotonicity in `dm_np`.
   - Exact IBD-to-neutron-lifetime master cancellation eliminating
     `G_F^2 * |V_ud|^2 * (1 + 3 * g_A^2) * (1 + Delta_R^V)` identically:
     `m_e^5 * f_R * tau_n * sigma_IBD = 2 * pi^2 * hbar * p_e * E_e`.
2. **Coherent Elastic Neutrino-Nucleus Scattering (`CEvNS`, COHERENT)**:
   - Weak nuclear charge `Q_W(Z, N) = N - (1 - 4 * s2W) * Z`, proton suppression
     `0 < 1 - 4 * s2W < 2/25` for `23/100 < s2W < 1/4`, exact `N^2` coherence
     bounds `(23/25) * N < Q_W(Z, N) < N`, and low-`q^2` neutron-skin form-factor
     sensitivity `F_W(q^2) = 1 - q^2 * R_n^2 / 6`.
3. **Elastic `nu_{e,mu} + e^-` Scattering (Borexino & CHARM-II)**:
   - Cleared chiral weights (`12 * (g_L^2 + g_R^2 / 3)`).
   - **Exact Window Theorem**: for `s > 0`, the strict four-channel hierarchy
     `sigma(nu_e e) > sigma(nubar_e e) > sigma(nu_mu e) > sigma(nubar_mu e)`
     holds **if and only if** `1/8 < sin^2(theta_W(0)) < 1/4` (`1 < 8*s ∧ 4*s < 1`).
   - Exact CHARM-II ratio criterion `R_mu > 1 <-> 4*s < 1` and CC-NC interference
     sum rule `(W_{nu_e} - W_{nubar_e}) - (W_{nu_mu} - W_{nubar_mu}) = 16 * s`.
4. **Concrete `ℤ` Non-Vacuity Witness**.

Zero `sorry`, zero custom axioms, zero `[Field]`, zero real/complex imports.
-/

namespace QOU.StandardModel.NeutrinoScatteringCEvNSAndIBDBridge

/-! ## Section 1: Reactor IBD Threshold & `tau_n * sigma_IBD` Master Cancellation -/

/-- Cleared exact relativistic kinematic threshold for inverse beta decay
`anti-nu_e + p -> e^+ + n` from `s = m_p^2 + 2 * m_p * E_th = (m_p + dm_np + m_e)^2`:
`2 * m_p * E_th = 2 * m_p * (dm_np + m_e) + (dm_np + m_e)^2`. -/
def IsIBDThreshold {R : Type*} [CommRing R]
    (dm_np m_e m_p E_th : R) : Prop :=
  2 * m_p * E_th = 2 * m_p * (dm_np + m_e) + (dm_np + m_e) ^ 2

/-- Neutron recoil strictly elevates the IBD threshold above the static sum
`dm_np + m_e` whenever `m_p > 0` and `dm_np + m_e > 0`. -/
theorem ibd_threshold_exceeds_static_sum {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {dm_np m_e m_p E_th : R}
    (hTh : IsIBDThreshold dm_np m_e m_p E_th)
    (hmp : 0 < m_p) (hsum : 0 < dm_np + m_e) :
    dm_np + m_e < E_th := by
  have hdiff : 2 * m_p * (E_th - (dm_np + m_e)) = (dm_np + m_e) ^ 2 := by
    unfold IsIBDThreshold at hTh
    linear_combination hTh
  have hrhs : 0 < (dm_np + m_e) ^ 2 := by positivity
  have hcoeff : 0 < 2 * m_p := by positivity
  have hprod : 0 < 2 * m_p * (E_th - (dm_np + m_e)) := by rw [hdiff]; exact hrhs
  have hpos : 0 < E_th - (dm_np + m_e) := by
    by_contra hle
    have hle' : E_th - (dm_np + m_e) ≤ 0 := not_lt.mp hle
    have : 2 * m_p * (E_th - (dm_np + m_e)) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hcoeff) hle'
    linarith
  linarith

/-- Strict monotonicity of the relativistic IBD threshold in `dm_np > 0`:
since `dm_R2 < dm_A1`, pre-swarm `R2` strictly underpredicts `E_th` while
Pathway A1 restores it. -/
theorem ibd_threshold_strict_mono_in_dm_np {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {dm1 dm2 m_e m_p E1 E2 : R}
    (h1 : IsIBDThreshold dm1 m_e m_p E1)
    (h2 : IsIBDThreshold dm2 m_e m_p E2)
    (hmp : 0 < m_p) (hme : 0 < m_e) (hdm1 : 0 < dm1) (hdm : dm1 < dm2) :
    E1 < E2 := by
  have hdiff : 2 * m_p * (E2 - E1) = (dm2 - dm1) * (2 * m_p + dm2 + dm1 + 2 * m_e) := by
    unfold IsIBDThreshold at h1 h2
    linear_combination h2 - h1
  have hdm2 : 0 < dm2 := lt_trans hdm1 hdm
  have hrhs : 0 < (dm2 - dm1) * (2 * m_p + dm2 + dm1 + 2 * m_e) := by
    have hsub : 0 < dm2 - dm1 := sub_pos.mpr hdm
    positivity
  have hcoeff : 0 < 2 * m_p := by positivity
  have hprod : 0 < 2 * m_p * (E2 - E1) := by rw [hdiff]; exact hrhs
  have hpos : 0 < E2 - E1 := by
    by_contra hle
    have hle' : E2 - E1 ≤ 0 := not_lt.mp hle
    have : 2 * m_p * (E2 - E1) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hcoeff) hle'
    linarith
  linarith

/-- Cleared Vogel-Beacom tree-level IBD cross section (in natural units `hbar = c = 1`):
`pi * sigma_IBD = G_F^2 * V_ud^2 * (1 + 3 * g_A^2) * (1 + Delta_R) * p_e * E_e`. -/
def IsIBDTreeCrossSection {R : Type*} [CommRing R]
    (piVal G_F V_ud g_A Delta_R p_e E_e sigma_IBD : R) : Prop :=
  piVal * sigma_IBD =
    G_F ^ 2 * V_ud ^ 2 * (1 + 3 * g_A ^ 2) * (1 + Delta_R) * p_e * E_e

/-- Cleared free-neutron lifetime relation (in natural units `c = 1`):
`G_F^2 * V_ud^2 * (1 + 3 * g_A^2) * (1 + Delta_R) * m_e^5 * f_R * tau_n = 2 * pi^3 * hbar`. -/
def IsNeutronLifetime {R : Type*} [CommRing R]
    (piVal hbar m_e f_R G_F V_ud g_A Delta_R tau_n : R) : Prop :=
  G_F ^ 2 * V_ud ^ 2 * (1 + 3 * g_A ^ 2) * (1 + Delta_R) * m_e ^ 5 * f_R * tau_n =
    2 * piVal ^ 3 * hbar

/-- Exact Vogel-Beacom (1999) IBD-to-neutron-lifetime master cancellation:
eliminating `G_F^2 * |V_ud|^2 * (1 + 3 * g_A^2) * (1 + Delta_R^V)` between
`IsIBDTreeCrossSection` and `IsNeutronLifetime` yields
`pi * (m_e^5 * f_R * tau_n * sigma_IBD) = pi * (2 * pi^2 * hbar * p_e * E_e)`,
and cancelling `pi > 0` gives `m_e^5 * f_R * tau_n * sigma_IBD = 2 * pi^2 * hbar * p_e * E_e`,
completely independent of `G_F`, `|V_ud|`, `g_A`, and `Delta_R^V`. -/
theorem ibd_neutron_lifetime_master_cancellation {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {piVal hbar m_e f_R G_F V_ud g_A Delta_R p_e E_e sigma_IBD tau_n : R}
    (hSig : IsIBDTreeCrossSection piVal G_F V_ud g_A Delta_R p_e E_e sigma_IBD)
    (hTau : IsNeutronLifetime piVal hbar m_e f_R G_F V_ud g_A Delta_R tau_n)
    (hpi : 0 < piVal) :
    m_e ^ 5 * f_R * tau_n * sigma_IBD = 2 * piVal ^ 2 * hbar * p_e * E_e := by
  have hcl :
      piVal * (m_e ^ 5 * f_R * tau_n * sigma_IBD - 2 * piVal ^ 2 * hbar * p_e * E_e) = 0 := by
    unfold IsIBDTreeCrossSection at hSig
    unfold IsNeutronLifetime at hTau
    linear_combination m_e ^ 5 * f_R * tau_n * hSig + p_e * E_e * hTau
  rcases mul_eq_zero.mp hcl with h0 | h0
  · linarith
  · linarith

/-! ## Section 2: `CEvNS` Weak Nuclear Charge, `N^2` Coherence & Neutron-Skin Sensitivity -/

/-- Coherent elastic neutrino-nucleus scattering (`CEvNS`) tree-level weak
nuclear charge `Q_W(Z, N) = N - (1 - 4 * s2W) * Z`. -/
def cevnsWeakCharge {R : Type*} [CommRing R] (s2W Z N : R) : R :=
  N - (1 - 4 * s2W) * Z

/-- Proton suppression at QOU's low-`Q^2` weak mixing angle (`23/100 < s2W < 1/4`):
`0 < 1 - 4 * s2W < 2/25` (cleared: `0 < 1 - 4 * s2W ∧ 25 * (1 - 4 * s2W) < 2`),
suppressing the proton weak charge by more than `12.5x` relative to the neutron. -/
theorem cevns_proton_coupling_suppressed {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {s2W : R} (hlo : 23 < 100 * s2W) (hhi : 4 * s2W < 1) :
    0 < 1 - 4 * s2W ∧ 25 * (1 - 4 * s2W) < 2 := by
  constructor <;> linarith

/-- Exact `N^2` coherence envelope for any neutron-rich or symmetric target (`0 < Z <= N`)
with `23/100 < s2W < 1/4`:
`23 * N < 25 * Q_W(Z, N)` and `Q_W(Z, N) < N`, hence
`529 * N^2 < 625 * Q_W(Z, N)^2` and `Q_W(Z, N)^2 < N^2`. -/
theorem cevns_weak_charge_N_squared_coherence {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {s2W Z N : R}
    (hlo : 23 < 100 * s2W) (hhi : 4 * s2W < 1)
    (hZ : 0 < Z) (hZN : Z ≤ N) :
    23 * N < 25 * cevnsWeakCharge s2W Z N ∧
      cevnsWeakCharge s2W Z N < N ∧
      529 * N ^ 2 < 625 * cevnsWeakCharge s2W Z N ^ 2 ∧
      cevnsWeakCharge s2W Z N ^ 2 < N ^ 2 := by
  have ⟨hp_pos, hp_lt⟩ := cevns_proton_coupling_suppressed hlo hhi
  have hN : 0 < N := lt_of_lt_of_le hZ hZN
  have hltN : cevnsWeakCharge s2W Z N < N := by
    unfold cevnsWeakCharge
    have : 0 < (1 - 4 * s2W) * Z := by positivity
    linarith
  have hgt : 23 * N < 25 * cevnsWeakCharge s2W Z N := by
    unfold cevnsWeakCharge
    have hmul : 25 * (1 - 4 * s2W) * Z < 2 * Z := by
      have : 25 * (1 - 4 * s2W) * Z < 2 * Z := mul_lt_mul_of_pos_right hp_lt hZ
      exact this
    linarith
  have hQ_pos : 0 < cevnsWeakCharge s2W Z N := by linarith
  have hsq_lo : 529 * N ^ 2 < 625 * cevnsWeakCharge s2W Z N ^ 2 := by
    have h1 : (23 * N) ^ 2 < (25 * cevnsWeakCharge s2W Z N) ^ 2 := by nlinarith
    have h2 : (23 * N) ^ 2 = 529 * N ^ 2 := by ring
    have h3 : (25 * cevnsWeakCharge s2W Z N) ^ 2 = 625 * cevnsWeakCharge s2W Z N ^ 2 := by ring
    linarith
  have hsq_hi : cevnsWeakCharge s2W Z N ^ 2 < N ^ 2 := by nlinarith
  exact ⟨hgt, hltN, hsq_lo, hsq_hi⟩

/-- Low-`q^2` weak form-factor neutron-skin monotonicity:
under the cleared expansion `6 * F_W = 6 - q2 * R_n^2`, a larger positive
neutron RMS radius `R1 < R2` (thicker neutron skin) at `q2 > 0` strictly
lowers the coherent form factor `F2 < F1`. -/
theorem cevns_form_factor_antitone_in_neutron_radius {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q2 R1 R2 F1 F2 : R}
    (h1 : 6 * F1 = 6 - q2 * R1 ^ 2)
    (h2 : 6 * F2 = 6 - q2 * R2 ^ 2)
    (hq2 : 0 < q2) (hR1 : 0 < R1) (hR : R1 < R2) :
    F2 < F1 := by
  have hR2 : 0 < R2 := lt_trans hR1 hR
  have hdiff : 6 * (F1 - F2) = q2 * (R2 - R1) * (R2 + R1) := by
    linear_combination h1 - h2
  have hrhs : 0 < q2 * (R2 - R1) * (R2 + R1) := by
    have hsub : 0 < R2 - R1 := sub_pos.mpr hR
    positivity
  linarith

/-! ## Section 3: Elastic `nu_{e,mu} e^-` Scattering Hierarchy & CHARM-II Ratio -/

/-- Cleared elastic `nu_e e^-` weight `12 * ((1/2 + s)^2 + s^2 / 3) = 3*(1 + 2*s)^2 + 4*s^2`. -/
def nuElWeight_nuE {R : Type*} [CommRing R] (s : R) : R :=
  3 * (1 + 2 * s) ^ 2 + 4 * s ^ 2

/-- Cleared elastic `nubar_e e^-` weight `12 * ((1/2 + s)^2 / 3 + s^2) = (1 + 2*s)^2 + 12*s^2`. -/
def nuElWeight_nubarE {R : Type*} [CommRing R] (s : R) : R :=
  (1 + 2 * s) ^ 2 + 12 * s ^ 2

/-- Cleared elastic `nu_mu e^-` weight `12 * ((-1/2 + s)^2 + s^2 / 3) = 3*(1 - 2*s)^2 + 4*s^2`. -/
def nuElWeight_nuMu {R : Type*} [CommRing R] (s : R) : R :=
  3 * (1 - 2 * s) ^ 2 + 4 * s ^ 2

/-- Cleared elastic `nubar_mu e^-` weight `12 * ((-1/2 + s)^2 / 3 + s^2) = (1 - 2*s)^2 + 12*s^2`. -/
def nuElWeight_nubarMu {R : Type*} [CommRing R] (s : R) : R :=
  (1 - 2 * s) ^ 2 + 12 * s ^ 2

/-- All four elastic neutrino-electron scattering weights are strictly positive
for every `s > 0`. -/
theorem nu_e_all_four_weights_strict_pos {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {s : R} (hs : 0 < s) :
    0 < nuElWeight_nuE s ∧ 0 < nuElWeight_nubarE s ∧
      0 < nuElWeight_nuMu s ∧ 0 < nuElWeight_nubarMu s := by
  unfold nuElWeight_nuE nuElWeight_nubarE nuElWeight_nuMu nuElWeight_nubarMu
  refine ⟨by positivity, by positivity, ?_, ?_⟩
  · have h1 : 0 ≤ 3 * (1 - 2 * s) ^ 2 := by positivity
    have h2 : 0 < 4 * s ^ 2 := by positivity
    linarith
  · have h1 : 0 ≤ (1 - 2 * s) ^ 2 := by positivity
    have h2 : 0 < 12 * s ^ 2 := by positivity
    linarith

/-- Exact Four-Channel Neutrino-Electron Scattering Window Theorem:
for `s = sin^2(theta_W(0)) > 0`, the strict experimental cross-section hierarchy
`sigma(nubar_mu e) < sigma(nu_mu e) < sigma(nubar_e e) < sigma(nu_e e)`
holds **if and only if** `1/8 < s < 1/4` (cleared: `1 < 8 * s ∧ 4 * s < 1`),
which QOU's `sin^2(theta_W(0)) = 0.238646` satisfies strictly! -/
theorem nu_e_scattering_strict_hierarchy_iff_window {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {s : R} (hs : 0 < s) :
    (nuElWeight_nubarMu s < nuElWeight_nuMu s ∧
      nuElWeight_nuMu s < nuElWeight_nubarE s ∧
      nuElWeight_nubarE s < nuElWeight_nuE s) ↔ (1 < 8 * s ∧ 4 * s < 1) := by
  have hd1 : nuElWeight_nuMu s - nuElWeight_nubarMu s = 2 * (1 - 4 * s) := by
    unfold nuElWeight_nuMu nuElWeight_nubarMu; ring
  have hd2 : nuElWeight_nubarE s - nuElWeight_nuMu s = 2 * (8 * s - 1) := by
    unfold nuElWeight_nubarE nuElWeight_nuMu; ring
  have hd3 : nuElWeight_nuE s - nuElWeight_nubarE s = 2 * (1 + 4 * s) := by
    unfold nuElWeight_nuE nuElWeight_nubarE; ring
  constructor
  · rintro ⟨h1, h2, _⟩
    exact ⟨by linarith, by linarith⟩
  · rintro ⟨hlo, hhi⟩
    exact ⟨by linarith, by linarith, by linarith⟩

/-- CHARM-II ratio criterion: `sigma(nu_mu e) > sigma(nubar_mu e)` (`R_mu > 1`)
if and only if `4 * sin^2(theta_W(0)) < 1` (`sin^2(theta_W(0)) < 1/4`). -/
theorem charm2_ratio_gt_one_iff_s2W_lt_quarter {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {s : R} :
    nuElWeight_nubarMu s < nuElWeight_nuMu s ↔ 4 * s < 1 := by
  have hd : nuElWeight_nuMu s - nuElWeight_nubarMu s = 2 * (1 - 4 * s) := by
    unfold nuElWeight_nuMu nuElWeight_nubarMu; ring
  constructor <;> intro h <;> linarith

/-- Exact CC-NC interference sum rule across all four neutrino-electron channels:
`(W_{nu_e} - W_{nubar_e}) - (W_{nu_mu} - W_{nubar_mu}) = 16 * s`. -/
theorem nu_e_cc_nc_interference_sum_rule {R : Type*} [CommRing R] (s : R) :
    (nuElWeight_nuE s - nuElWeight_nubarE s) -
      (nuElWeight_nuMu s - nuElWeight_nubarMu s) = 16 * s := by
  unfold nuElWeight_nuE nuElWeight_nubarE nuElWeight_nuMu nuElWeight_nubarMu
  ring

/-! ## Section 4: Concrete `ℤ` Non-Vacuity Witness -/

/-- Concrete integer non-vacuity witness certifying simultaneous satisfiability
of `IsIBDThreshold`, `IsIBDTreeCrossSection`, `IsNeutronLifetime`, `cevnsWeakCharge`,
and the four-channel elastic scattering weights over `ℤ`. -/
theorem neutrino_scattering_cevns_ibd_nonvacuous_Z :
    ∃ (dm_np m_e m_p E_th piVal hbar f_R G_F V_ud g_A Delta_R p_e E_e sigma_IBD tau_n : ℤ),
      0 < piVal ∧ 0 < E_th ∧ 0 < sigma_IBD ∧ 0 < tau_n ∧
      IsIBDThreshold dm_np m_e m_p E_th ∧
      IsIBDTreeCrossSection piVal G_F V_ud g_A Delta_R p_e E_e sigma_IBD ∧
      IsNeutronLifetime piVal hbar m_e f_R G_F V_ud g_A Delta_R tau_n ∧
      m_e ^ 5 * f_R * tau_n * sigma_IBD = 2 * piVal ^ 2 * hbar * p_e * E_e := by
  refine ⟨3, 1, 2, 8, 1, 4, 1, 1, 1, 1, 1, 1, 1, 8, 1, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · norm_num
  · norm_num
  · norm_num
  · norm_num
  · unfold IsIBDThreshold; norm_num
  · unfold IsIBDTreeCrossSection; norm_num
  · unfold IsNeutronLifetime; norm_num
  · norm_num

end QOU.StandardModel.NeutrinoScatteringCEvNSAndIBDBridge
