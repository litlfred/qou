import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Vector-Meson Leptonic & Radiative M1 Decays, Van Royen-Weisskopf 9:1:2, KSRF, and 4:1 K*0/K*+ Bridge

Pure Stage-T2 (`[CommRing R]` / `[IsStrictOrderedRing R]`) algebraic formalisation of
vector-meson leptonic decays (`V -> e+ e-`), the KSRF / Sakurai VMD identities, and
Becchi-Morpurgo magnetic-dipole radiative decays (`V -> P gamma`):

1. **Exact `SU(3)` Van Royen-Weisskopf `9 : 1 : 2` & Heavy-Quarkonium `4 : 1` Charge Ratios:**
   For `e_u = 2/3, e_d = -1/3, e_s = -1/3, e_c = 2/3, e_b = -1/3` (cleared by `3`),
   the squared vector-meson effective charges satisfy
   `e_rho^2 : e_omega^2 : e_phi^2 = 9 : 1 : 2`, `e_{J/psi}^2 : e_{Upsilon}^2 = 4 : 1`,
   and the exact `SU(3)` nonet trace `e_rho^2 + e_omega^2 + e_phi^2 = e_u^2 + e_d^2 + e_s^2`.
2. **Exact `omega - phi` Orthogonal Mixing Trace Invariance:**
   For any `(c, s)` with `c^2 + s^2 = 1`, the rotated `(omega, phi)` squared-charge sum
   is identically invariant (`e_om_mix^2 + e_phi_mix^2 = e_om_ideal^2 + e_phi_ideal^2`).
3. **Exact KSRF & Sakurai VMD `g_rho`-Elimination Identities:**
   Combining `m_rho^2 = 2 * g_rho^2 * f_pi^2`, `Gamma(rho -> e+ e-) = 4 pi alpha^2 m_rho / (3 g_rho^2)`,
   and `Gamma(rho -> pi pi) = g_rho^2 m_rho beta^3 / (48 pi)` yields:
   - Exact KSRF leptonic identity `3 * m_rho * Gamma(rho -> e+ e-) = 8 * pi * alpha^2 * f_pi^2`,
   - Exact Sakurai coupling-free & `pi`-free product `36 * Gamma(rho -> pi pi) * Gamma(rho -> e+ e-) = alpha^2 * m_rho^2 * beta^3`,
   - Exact KSRF hadronic elimination `96 * pi * f_pi^2 * Gamma(rho -> pi pi) = m_rho^3 * beta^3`.
4. **Exact Becchi-Morpurgo `9 : 1` (`omega / rho`), `4 : 1` (`K*0 / K*+`), & Pion-Cloud Shift:**
   Proves `(mu_u - mu_d)^2 = 9 * (mu_u + mu_d)^2` in the isospin limit (`mu_u = -2 * mu_d`),
   `(mu_d + mu_s)^2 = 4 * (mu_u + mu_s)^2` in the `SU(3)` limit (`mu_s = mu_d`), and the exact
   pion-cloud shift `(mu_u - mu_d)^2 - 9 * (mu_u + mu_d)^2 = 36 * delta * (mu_0 - delta) > 0`,
   explaining why Wave-1's isovector pion cloud lifts `Gamma(omega -> pi0 gamma) / Gamma(rho -> pi gamma)`
   above `9` toward the PDG value `10.6`.
5. **Exact `K*0 / K*+` `SU(3)`-Breaking Dominance & Monotonicity Theorem (`r > 1/2`):**
   With `r = mu_s / mu_d = m_u / m_s`, proves `(1 + r)^2 - (2 - r)^2 = 3 * (2 * r - 1)`,
   establishing `(1 + r)^2 > (2 - r)^2` iff `1 < 2 * r`, strictly proving why neutral
   `K*0 -> K0 gamma` is brighter than charged `K*+ -> K+ gamma` for all `1/2 < r <= 1`,
   and strictly increasing in `r` up to the `4 : 1` `SU(3)` ceiling.
6. **Exact `M1` Photon Kinematics & Relativistic Recoil Bounds (`1/2 < E_P / M_V < 1`):**
   From `2 * M_V * k_gam = M_V^2 - M_P^2` and `2 * M_V * E_P = M_V^2 + M_P^2` with `0 < M_P < M_V`,
   proves `0 < k_gam`, `E_P + k_gam = M_V`, `M_V * (E_P - k_gam) = M_P^2`, and `M_V < 2 * E_P < 2 * M_V`.

Zero `ℝ`, zero `ℂ`, zero `ℚ`, zero `[Field]`, zero `Matrix`, zero `Classical`,
completely proved, zero custom axioms.
-/

namespace QOU.StandardModel.VectorMesonLeptonicRadiativeAndKSRFBridge

/-- Helper: cancel a strictly positive left factor from a strict product inequality. -/
private lemma lt_of_mul_lt_mul_pos_left {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {c a b : R} (hc : 0 < c) (h : c * a < c * b) : a < b := by
  by_contra hnot
  have hle : b ≤ a := le_of_not_gt hnot
  have hba : c * b ≤ c * a := mul_le_mul_of_nonneg_left hle (le_of_lt hc)
  exact not_lt_of_ge hba h

/-- Theorem 1 (Exact Van Royen-Weisskopf `9 : 1 : 2` & Heavy-Quarkonium `4 : 1` Charge Ratios):
Over any `[CommRing R]` with strict linear order, given cleared quark electric charges
`3 * eu = 2`, `3 * ed = -1`, `3 * es = -1`, `3 * ec = 2`, `3 * eb = -1`, and cleared squared
effective charges `2 * e_rho_sq = (eu - ed)^2`, `2 * e_om_sq = (eu + ed)^2`, `e_phi_sq = es^2`,
`e_jpsi_sq = ec^2`, `e_ups_sq = eb^2`:
1. Exact `9 : 1 : 2` ratios: `e_rho_sq = 9 * e_om_sq`, `e_phi_sq = 2 * e_om_sq`,
   `2 * e_rho_sq = 9 * e_phi_sq`.
2. Exact `18`-cleared values: `18 * e_rho_sq = 9`, `18 * e_om_sq = 1`, `18 * e_phi_sq = 2`.
3. Exact heavy-quarkonium `4 : 1` lock: `e_jpsi_sq = 4 * e_ups_sq` (`9 * e_jpsi_sq = 4`, `9 * e_ups_sq = 1`).
4. Exact `SU(3)` nonet trace identity: `e_rho_sq + e_om_sq + e_phi_sq = eu^2 + ed^2 + es^2`. -/
theorem van_royen_weisskopf_su3_9_1_2_and_quarkonium_4_1
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (eu ed es ec eb e_rho_sq e_om_sq e_phi_sq e_jpsi_sq e_ups_sq : R)
    (heu : 3 * eu = 2) (hed : 3 * ed = -1) (hes : 3 * es = -1)
    (hec : 3 * ec = 2) (heb : 3 * eb = -1)
    (hrho : 2 * e_rho_sq = (eu - ed) ^ 2)
    (hom : 2 * e_om_sq = (eu + ed) ^ 2)
    (hphi : e_phi_sq = es ^ 2)
    (hjpsi : e_jpsi_sq = ec ^ 2)
    (hups : e_ups_sq = eb ^ 2) :
    (e_rho_sq = 9 * e_om_sq) ∧
    (e_phi_sq = 2 * e_om_sq) ∧
    (2 * e_rho_sq = 9 * e_phi_sq) ∧
    (18 * e_rho_sq = 9) ∧
    (18 * e_om_sq = 1) ∧
    (18 * e_phi_sq = 2) ∧
    (e_jpsi_sq = 4 * e_ups_sq) ∧
    (9 * e_jpsi_sq = 4) ∧
    (9 * e_ups_sq = 1) ∧
    (e_rho_sq + e_om_sq + e_phi_sq = eu ^ 2 + ed ^ 2 + es ^ 2) := by
  have h18rho : 18 * e_rho_sq = 9 := by
    linear_combination 9 * hrho + (3 * eu - 3 * ed + 3) * (heu - hed)
  have h18om : 18 * e_om_sq = 1 := by
    linear_combination 9 * hom + (3 * eu + 3 * ed + 1) * (heu + hed)
  have h18phi : 18 * e_phi_sq = 2 := by
    linear_combination 18 * hphi + 2 * (3 * es - 1) * hes
  have h9jpsi : 9 * e_jpsi_sq = 4 := by
    linear_combination 9 * hjpsi + (3 * ec + 2) * hec
  have h9ups : 9 * e_ups_sq = 1 := by
    linear_combination 9 * hups + (3 * eb - 1) * heb
  have htrace2 : 2 * (e_rho_sq + e_om_sq + e_phi_sq) = 2 * (eu ^ 2 + ed ^ 2 + es ^ 2) := by
    linear_combination hrho + hom + 2 * hphi
  refine ⟨by linarith only [h18rho, h18om], by linarith only [h18phi, h18om],
          by linarith only [h18rho, h18phi], h18rho, h18om, h18phi,
          by linarith only [h9jpsi, h9ups], h9jpsi, h9ups, by linarith only [htrace2]⟩

/-- Theorem 2 (Exact `omega - phi` Orthogonal Mixing Charge-Squared Trace Invariance):
Over any `[CommRing R]`, rotating the ideal `(omega, phi)` charge amplitudes `(a_om, a_phi)`
by any orthogonal matrix `((c, s), (-s, c))` with `c^2 + s^2 = 1` preserves the sum of
squared charges identically: `a_om_mix^2 + a_phi_mix^2 = a_om^2 + a_phi^2`. -/
theorem omega_phi_mixing_trace_invariance
    {R : Type*} [CommRing R] (a_om a_phi c s : R) (hcs : c ^ 2 + s ^ 2 = 1) :
    (c * a_om + s * a_phi) ^ 2 + (-s * a_om + c * a_phi) ^ 2 = a_om ^ 2 + a_phi ^ 2 := by
  linear_combination (a_om ^ 2 + a_phi ^ 2) * hcs

/-- Theorem 3 (Exact KSRF & Sakurai VMD `g_rho`-Elimination and Product Identities):
Over any `[CommRing R]` with strict linear order, given `g_rho_sq > 0`, `m_rho > 0`, `pi_val > 0`,
KSRF-I relation `m_rho^2 = 2 * g_rho_sq * f_pi^2`, Sakurai leptonic width
`3 * g_rho_sq * G_ee = 4 * pi_val * alpha^2 * m_rho`, and hadronic width
`48 * pi_val * G_pipi = g_rho_sq * m_rho * beta3`:
1. Exact KSRF `g_rho`-free leptonic identity: `3 * m_rho * G_ee = 8 * pi_val * alpha^2 * f_pi^2`.
2. Exact Sakurai `g_rho`-free & `pi`-free hadronic-leptonic product:
   `36 * G_pipi * G_ee = alpha^2 * m_rho^2 * beta3`.
3. Exact KSRF `g_rho`-free hadronic elimination:
   `96 * pi_val * f_pi^2 * G_pipi = m_rho^3 * beta3`. -/
theorem ksrf_sakurai_g_rho_elimination_and_product_identities
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (m_rho f_pi g_rho_sq pi_val alpha beta3 G_ee G_pipi : R)
    (hg_pos : 0 < g_rho_sq) (hpi_pos : 0 < pi_val)
    (hksrf : m_rho ^ 2 = 2 * g_rho_sq * f_pi ^ 2)
    (hGee : 3 * g_rho_sq * G_ee = 4 * pi_val * alpha ^ 2 * m_rho)
    (hGpipi : 48 * pi_val * G_pipi = g_rho_sq * m_rho * beta3) :
    (3 * m_rho * G_ee = 8 * pi_val * alpha ^ 2 * f_pi ^ 2) ∧
    (36 * G_pipi * G_ee = alpha ^ 2 * m_rho ^ 2 * beta3) ∧
    (96 * pi_val * f_pi ^ 2 * G_pipi = m_rho ^ 3 * beta3) := by
  have h1_mul : g_rho_sq * (3 * m_rho * G_ee) = g_rho_sq * (8 * pi_val * alpha ^ 2 * f_pi ^ 2) := by
    linear_combination m_rho * hGee + 4 * pi_val * alpha ^ 2 * hksrf
  have h1 : 3 * m_rho * G_ee = 8 * pi_val * alpha ^ 2 * f_pi ^ 2 := by
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have h := mul_lt_mul_of_pos_left hlt hg_pos; linarith only [h, h1_mul]
    · have h := mul_lt_mul_of_pos_left hgt hg_pos; linarith only [h, h1_mul]
  have hprod_mul : (4 * pi_val * g_rho_sq) * (36 * G_pipi * G_ee) =
      (4 * pi_val * g_rho_sq) * (alpha ^ 2 * m_rho ^ 2 * beta3) := by
    linear_combination 3 * g_rho_sq * G_ee * hGpipi + g_rho_sq * m_rho * beta3 * hGee
  have h4pig : 0 < 4 * pi_val * g_rho_sq := by
    have h4pi : 0 < 4 * pi_val := by linarith only [hpi_pos]
    exact mul_pos h4pi hg_pos
  have h2 : 36 * G_pipi * G_ee = alpha ^ 2 * m_rho ^ 2 * beta3 := by
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have h := mul_lt_mul_of_pos_left hlt h4pig; linarith only [h, hprod_mul]
    · have h := mul_lt_mul_of_pos_left hgt h4pig; linarith only [h, hprod_mul]
  have h3 : 96 * pi_val * f_pi ^ 2 * G_pipi = m_rho ^ 3 * beta3 := by
    linear_combination 2 * f_pi ^ 2 * hGpipi - m_rho * beta3 * hksrf
  exact ⟨h1, h2, h3⟩

/-- Theorem 4 (Becchi-Morpurgo `9 : 1`, `4 : 1`, & Cloudy-Bag Pion-Cloud Enhancement Lock):
Over any `[CommRing R]` with strict linear order:
1. Exact `9 : 1` `omega / rho` M1 ratio in the isospin limit (`mu_u = -2 * mu_d`):
   `(mu_u - mu_d)^2 = 9 * (mu_u + mu_d)^2`, with `mu_u - mu_d = mu_p` where `3 * mu_p = 4 * mu_u - mu_d`.
2. Exact `4 : 1` `K*0 / K*+` M1 ratio in the `SU(3)` limit (`mu_u = -2 * mu_d`, `mu_s = mu_d`):
   `(mu_d + mu_s)^2 = 4 * (mu_u + mu_s)^2`.
3. Exact Cloudy-Bag pion-cloud shift identity: if `mu_u = 2 * mu0 - delta` and `mu_d = -mu0 - delta`
   (preserving `mu_u - mu_d = 3 * mu0` while shifting `mu_u + mu_d = mu0 - 2 * delta`), then
   `(mu_u - mu_d)^2 - 9 * (mu_u + mu_d)^2 = 36 * delta * (mu0 - delta)`, which is strictly
   positive whenever `0 < delta < mu0`, raising `Gamma(omega -> pi0 gamma) / Gamma(rho -> pi gamma)`
   strictly above `9`! -/
theorem becchi_morpurgo_9_to_1_and_4_to_1_su3_radiative_locks
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (mu_u mu_d mu_s mu_p mu0 delta : R)
    (h_iso : mu_u = -2 * mu_d)
    (h_su3 : mu_s = mu_d)
    (h_mup : 3 * mu_p = 4 * mu_u - mu_d) :
    ((mu_u - mu_d) ^ 2 = 9 * (mu_u + mu_d) ^ 2) ∧
    (mu_u - mu_d = mu_p) ∧
    ((mu_d + mu_s) ^ 2 = 4 * (mu_u + mu_s) ^ 2) ∧
    (((2 * mu0 - delta) - (-mu0 - delta)) ^ 2 - 9 * ((2 * mu0 - delta) + (-mu0 - delta)) ^ 2 =
      36 * delta * (mu0 - delta)) ∧
    (0 < delta → delta < mu0 →
      9 * ((2 * mu0 - delta) + (-mu0 - delta)) ^ 2 < ((2 * mu0 - delta) - (-mu0 - delta)) ^ 2) := by
  have h91 : (mu_u - mu_d) ^ 2 = 9 * (mu_u + mu_d) ^ 2 := by
    rw [h_iso]; ring
  have hmup_eq : mu_u - mu_d = mu_p := by
    have h3 : 3 * (mu_u - mu_d) = 3 * mu_p := by
      linear_combination -h_mup - h_iso
    linarith only [h3]
  have h41 : (mu_d + mu_s) ^ 2 = 4 * (mu_u + mu_s) ^ 2 := by
    rw [h_iso, h_su3]; ring
  have hshift :
      ((2 * mu0 - delta) - (-mu0 - delta)) ^ 2 - 9 * ((2 * mu0 - delta) + (-mu0 - delta)) ^ 2 =
        36 * delta * (mu0 - delta) := by ring
  refine ⟨h91, hmup_eq, h41, hshift, ?_⟩
  intro hd hdm
  have hpos : 0 < 36 * delta * (mu0 - delta) :=
    mul_pos (by linarith only [hd]) (by linarith only [hdm])
  linarith only [hshift, hpos]

/-- Theorem 5 (Exact `K*0 / K*+` `SU(3)`-Breaking Dominance & Monotonicity Theorem):
In the constituent quark model with `mu_u = -2 * mu_d` and `mu_s = r * mu_d` (`r = m_u / m_s`):
1. Exact cleared identity: `(1 + r)^2 - (2 - r)^2 = 3 * (2 * r - 1)`.
2. Exact threshold equivalence: `(2 - r)^2 < (1 + r)^2` if and only if `1 < 2 * r` (`r > 1/2`),
   rigorously proving why neutral `K*0 -> K0 gamma` is strictly brighter than charged
   `K*+ -> K+ gamma` for every `1/2 < r <= 1` (including all QOU arms `r in [0.635, 0.670]`).
3. Exact strict monotonicity in `r`: whenever `0 < r1 < r2` and `r2 < 2`,
   `(1 + r1)^2 * (2 - r2)^2 < (1 + r2)^2 * (2 - r1)^2`, proving the `K*0/K*+` ratio rises
   strictly from `1` at `r = 1/2` to the `SU(3)` ceiling `4` at `r = 1`. -/
theorem kstar_neutral_vs_charged_su3_breaking_dominance
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (r r1 r2 : R) :
    ((1 + r) ^ 2 - (2 - r) ^ 2 = 3 * (2 * r - 1)) ∧
    ((2 - r) ^ 2 < (1 + r) ^ 2 ↔ 1 < 2 * r) ∧
    (0 < r1 → r1 < r2 → r2 < 2 →
      (1 + r1) ^ 2 * (2 - r2) ^ 2 < (1 + r2) ^ 2 * (2 - r1) ^ 2) := by
  have hid : (1 + r) ^ 2 - (2 - r) ^ 2 = 3 * (2 * r - 1) := by ring
  refine ⟨hid, ?_, ?_⟩
  · constructor
    · intro hlt; linarith only [hid, hlt]
    · intro hr; linarith only [hid, hr]
  · intro hr1 h12 hr2
    have hfac :
        (1 + r2) ^ 2 * (2 - r1) ^ 2 - (1 + r1) ^ 2 * (2 - r2) ^ 2 =
          3 * (r2 - r1) * ((1 + r2) * (2 - r1) + (1 + r1) * (2 - r2)) := by ring
    have ha : 0 < (1 + r2) * (2 - r1) := mul_pos (by linarith only [hr1, h12]) (by linarith only [h12, hr2])
    have hb : 0 < (1 + r1) * (2 - r2) := mul_pos (by linarith only [hr1]) (by linarith only [hr2])
    have hpos : 0 < 3 * (r2 - r1) * ((1 + r2) * (2 - r1) + (1 + r1) * (2 - r2)) :=
      mul_pos (by linarith only [h12]) (by linarith only [ha, hb])
    linarith only [hfac, hpos]

/-- Theorem 6 (Exact `M1` Photon Kinematics & Relativistic Recoil Bounds `1/2 < E_P / M_V < 1`):
Over any `[CommRing R]` with strict linear order, given `0 < M_P < M_V`, photon energy
`2 * M_V * k_gam = M_V^2 - M_P^2`, and recoil pseudoscalar energy `2 * M_V * E_P = M_V^2 + M_P^2`:
1. Strict photon positivity: `0 < k_gam`.
2. Exact energy conservation: `E_P + k_gam = M_V`.
3. Exact cleared mass-shell recoil difference: `M_V * (E_P - k_gam) = M_P^2`.
4. Exact strict recoil bounds: `M_V < 2 * E_P` and `E_P < M_V` (i.e., `1/2 < E_P / M_V < 1`). -/
theorem m1_photon_kinematics_and_recoil_bounds
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (M_V M_P k_gam E_P : R)
    (hMP : 0 < M_P) (hMV_gt : M_P < M_V)
    (hk : 2 * M_V * k_gam = M_V ^ 2 - M_P ^ 2)
    (hEP : 2 * M_V * E_P = M_V ^ 2 + M_P ^ 2) :
    (0 < k_gam) ∧
    (E_P + k_gam = M_V) ∧
    (M_V * (E_P - k_gam) = M_P ^ 2) ∧
    (M_V < 2 * E_P) ∧
    (E_P < M_V) := by
  have hMV : 0 < M_V := lt_trans hMP hMV_gt
  have h2MV : 0 < 2 * M_V := by linarith only [hMV]
  have hk_pos : 0 < k_gam := by
    have hdiff : 0 < (M_V - M_P) * (M_V + M_P) :=
      mul_pos (by linarith only [hMV_gt]) (by linarith only [hMV, hMP])
    have hid : M_V ^ 2 - M_P ^ 2 = (M_V - M_P) * (M_V + M_P) := by ring
    have hz : (2 * M_V) * 0 = 0 := by ring
    exact lt_of_mul_lt_mul_pos_left h2MV (by linarith only [hk, hdiff, hid, hz])
  have hsum_mul : (2 * M_V) * (E_P + k_gam) = (2 * M_V) * M_V := by
    linear_combination hEP + hk
  have hsum : E_P + k_gam = M_V := by
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have h := mul_lt_mul_of_pos_left hlt h2MV; linarith only [h, hsum_mul]
    · have h := mul_lt_mul_of_pos_left hgt h2MV; linarith only [h, hsum_mul]
  have hdiff_mul : 2 * (M_V * (E_P - k_gam)) = 2 * M_P ^ 2 := by
    linear_combination hEP - hk
  have hdiff_eq : M_V * (E_P - k_gam) = M_P ^ 2 := by linarith only [hdiff_mul]
  have hEP_lb : M_V < 2 * E_P := by
    have hMP2 : 0 < M_P ^ 2 := by
      have h := mul_pos hMP hMP
      have hid : M_P ^ 2 = M_P * M_P := by ring
      linarith only [h, hid]
    have hmul : M_V * M_V < M_V * (2 * E_P) := by
      have hid : M_V * (2 * E_P) = 2 * M_V * E_P := by ring
      have hid2 : M_V * M_V = M_V ^ 2 := by ring
      linarith only [hEP, hMP2, hid, hid2]
    exact lt_of_mul_lt_mul_pos_left hMV hmul
  have hEP_ub : E_P < M_V := by linarith only [hsum, hk_pos]
  exact ⟨hk_pos, hsum, hdiff_eq, hEP_lb, hEP_ub⟩

end QOU.StandardModel.VectorMesonLeptonicRadiativeAndKSRFBridge
