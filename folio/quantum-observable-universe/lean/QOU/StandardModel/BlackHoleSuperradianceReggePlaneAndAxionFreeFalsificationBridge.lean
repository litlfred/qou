/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Black-Hole Superradiance Spin-Mass Regge Plane & Decisive Axion-Free Strong-CP Falsification Bridge

Exact Stage-`T2` commutative-ring and strictly-ordered-ring algebraic formalization connecting
QOU's `#21866` real-`q` axion-free Strong-CP closure and `#21810` confined `SU(7)_dark` to
stellar-mass (`Cygnus X-1`, `M33 X-7`, `GRS 1915+105`, `GW150914`) and supermassive
(`Sgr A*`, `M87*`) black-hole superradiance bounds and `LVK` / `LISA` continuous-GW searches:

- **§1 Exact Kerr Regge-Plane Spin-Down Boundary & AM-GM Saturation:**
  - `regge_plane_spin_down_am_gm_bound`: cleared `(m^2 + 4 * alpha_g^2) * chi_crit = 4 * m * alpha_g`
    forces `0 < chi_crit ≤ 1` with exact equality `chi_crit = 1 ↔ 2 * alpha_g = m`.
  - `kerr_superradiance_threshold_iff_regge_bound`: exact algebraic equivalence
    `2 * alpha_g * (1 + s) < m * chi ↔ chi_crit < chi` (cleared superradiance `omega < m * Omega_H`).
  - `regge_exclusion_window_monotonicity`: heavier black holes (`M_1 < M_2`) probe strictly
    lighter boson masses (`mu_2 < mu_1`) at fixed gravitational coupling `alpha_g`.
- **§2 Boson-Cloud Annihilation Monochromatic GW Frequency, Positive Drift & Mass Ceiling:**
  - `boson_cloud_annihilation_frequency_binding`: cleared `2 * n^2 * pi_h * f_GW = mu_c2 * (2 * n^2 - alpha_g^2)`
    forces strict binding redshift `f_GW < f_2C` below twice the Compton frequency.
  - `boson_cloud_positive_spinup_drift_vs_pulsar`: self-gravity depletion (`M_c_dot < 0`) forces
    strictly positive frequency drift `0 < f_dot_cloud`, opposite in sign to spinning-down pulsars
    (`f_dot_pulsar < 0`).
  - `superradiant_cloud_mass_extraction_ceiling`: cleared angular-momentum conservation
    `m * Delta_M = alpha_g * Delta_chi * M` bounds extracted mass fraction `10 * Delta_M ≤ M`
    (`Delta_M / M ≤ 0.10`) for `2 * alpha_g ≤ m` and `5 * Delta_chi ≤ 1`.
- **§3 Decisive Axion-Free Strong-CP Lock (`#21866`) & Heavy `SU(7)_dark` Immunity (`#21810`):**
  - `axion_free_qou_zero_superradiant_gap_and_gw_null`: `N_ULB = 0` locks identically zero
    Regge spin-down (`Delta_M_QOU = 0`) and zero boson-cloud GW strain (`h_0_QOU = 0`); any
    confirmed positive-drift detection (`0 < h_0_obs`) strictly falsifies `N_ULB = 0`.
  - `su7_dark_heavy_confinement_no_superradiance`: heavy confined `SU(7)_dark` (`m < 2 * alpha_g_dark`)
    algebraically violates `2 * alpha_g_dark * (1 + s) < m * chi` for every physical spin `chi ≤ 1`.
- **§4 Zero-Global-Instance Tier-2 Quarantine Premises & Concrete Model Witness:**
  - `StellarReggeSpinPremise`, `SMBHReggeSpinPremise`, `LVKO3BosonCloudSearchPremise`,
    `LISACWForecastPremise`, `superradiance_regge_tier2_quarantine_closure`, and
    `bh_superradiance_regge_model_witness`.
-/

namespace QOU.StandardModel.BlackHoleSuperradianceReggePlaneAndAxionFreeFalsificationBridge

/-! ## §1. Exact Kerr Regge-Plane Spin-Down Boundary & AM-GM Saturation -/

section KerrReggePlane

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 1 (Regge-Plane Critical Spin `chi_crit ≤ 1` & Exact AM-GM Saturation):**
Under the cleared Regge-plane spin-down boundary `(m^2 + 4 * alpha_g^2) * chi_crit = 4 * m * alpha_g`
with `0 < m` and `0 < alpha_g`:
1. `0 < chi_crit ∧ chi_crit ≤ 1`,
2. `chi_crit = 1 ↔ 2 * alpha_g = m` (exact AM-GM saturation at `alpha_g = m / 2`),
3. `2 * alpha_g ≠ m → chi_crit < 1`. -/
theorem regge_plane_spin_down_am_gm_bound
    (m alpha_g chi_crit : R)
    (hm : 0 < m) (ha : 0 < alpha_g)
    (hregge : (m ^ 2 + 4 * alpha_g ^ 2) * chi_crit = 4 * m * alpha_g) :
    (0 < chi_crit ∧ chi_crit ≤ 1) ∧
    (chi_crit = 1 ↔ 2 * alpha_g = m) ∧
    (2 * alpha_g ≠ m → chi_crit < 1) := by
  have hden : 0 < m ^ 2 + 4 * alpha_g ^ 2 := by positivity
  have hnum : 0 < 4 * m * alpha_g := by positivity
  have hpos : 0 < chi_crit := by
    by_contra hle
    have hnp : (m ^ 2 + 4 * alpha_g ^ 2) * chi_crit ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) (le_of_not_gt hle)
    linarith
  have hgap : (m ^ 2 + 4 * alpha_g ^ 2) * (1 - chi_crit) = (m - 2 * alpha_g) ^ 2 := by
    calc
      (m ^ 2 + 4 * alpha_g ^ 2) * (1 - chi_crit)
          = (m ^ 2 + 4 * alpha_g ^ 2) - (m ^ 2 + 4 * alpha_g ^ 2) * chi_crit := by ring
      _ = (m ^ 2 + 4 * alpha_g ^ 2) - 4 * m * alpha_g := by rw [hregge]
      _ = (m - 2 * alpha_g) ^ 2 := by ring
  have hle1 : chi_crit ≤ 1 := by
    by_contra hgt
    have hneg : (m ^ 2 + 4 * alpha_g ^ 2) * (1 - chi_crit) < 0 :=
      mul_neg_of_pos_of_neg hden (by linarith [lt_of_not_ge hgt])
    have hsq : 0 ≤ (m - 2 * alpha_g) ^ 2 := sq_nonneg (m - 2 * alpha_g)
    linarith
  have hiff : chi_crit = 1 ↔ 2 * alpha_g = m := by
    constructor
    · intro h1
      rw [h1, sub_self, mul_zero] at hgap
      have hsub : m - 2 * alpha_g = 0 := by
        have hmul : (m - 2 * alpha_g) * (m - 2 * alpha_g) = 0 := by
          have : (m - 2 * alpha_g) ^ 2 = (m - 2 * alpha_g) * (m - 2 * alpha_g) := by ring
          linarith
        exact (mul_eq_zero.mp hmul).elim id id
      linarith
    · intro heq
      have h0 : m - 2 * alpha_g = 0 := by linarith
      rw [h0] at hgap
      have hzero : (m ^ 2 + 4 * alpha_g ^ 2) * (1 - chi_crit) = 0 := by
        have : (0 : R) ^ 2 = 0 := by ring
        linarith
      have hsub : 1 - chi_crit = 0 := (mul_eq_zero.mp hzero).resolve_left (ne_of_gt hden)
      linarith
  refine ⟨⟨hpos, hle1⟩, hiff, ?_⟩
  intro hne
  exact lt_of_le_of_ne hle1 (fun h1 => hne (hiff.mp h1))

/-- **Theorem 2 (Exact Algebraic Equivalence of Kerr Superradiance & Regge Spin Inequality):**
For Kerr spin `0 < chi` with `s^2 + chi^2 = 1` (`0 ≤ s`), positive `m, alpha_g` satisfying
`2 * alpha_g < m * chi`, and Regge critical spin `(m^2 + 4 * alpha_g^2) * chi_crit = 4 * m * alpha_g`,
prove the exact equivalence:
**`2 * alpha_g * (1 + s) < m * chi ↔ chi_crit < chi`** (superradiant instability `omega < m * Omega_H`
holds if and only if the black hole spin strictly exceeds the Regge boundary `chi_crit`). -/
theorem kerr_superradiance_threshold_iff_regge_bound
    (m alpha_g chi s chi_crit : R)
    (hm : 0 < m) (ha : 0 < alpha_g) (hchi : 0 < chi) (hs : 0 ≤ s)
    (hs2 : s ^ 2 + chi ^ 2 = 1)
    (hmin : 2 * alpha_g < m * chi)
    (hregge : (m ^ 2 + 4 * alpha_g ^ 2) * chi_crit = 4 * m * alpha_g) :
    2 * alpha_g * (1 + s) < m * chi ↔ chi_crit < chi := by
  have hden : 0 < m ^ 2 + 4 * alpha_g ^ 2 := by positivity
  have hdiff_id :
      (m * chi - 2 * alpha_g) ^ 2 - (2 * alpha_g * s) ^ 2 =
        chi * (m ^ 2 + 4 * alpha_g ^ 2) * (chi - chi_crit) := by
    calc
      (m * chi - 2 * alpha_g) ^ 2 - (2 * alpha_g * s) ^ 2
          = m ^ 2 * chi ^ 2 - 4 * m * alpha_g * chi + 4 * alpha_g ^ 2 * (1 - s ^ 2) := by ring
      _ = m ^ 2 * chi ^ 2 - 4 * m * alpha_g * chi + 4 * alpha_g ^ 2 * chi ^ 2 := by
            have h1s : 1 - s ^ 2 = chi ^ 2 := by linarith
            rw [h1s]
      _ = chi * ((m ^ 2 + 4 * alpha_g ^ 2) * chi - 4 * m * alpha_g) := by ring
      _ = chi * ((m ^ 2 + 4 * alpha_g ^ 2) * chi - (m ^ 2 + 4 * alpha_g ^ 2) * chi_crit) := by
            rw [← hregge]
      _ = chi * (m ^ 2 + 4 * alpha_g ^ 2) * (chi - chi_crit) := by ring
  have hlhs_nn : 0 ≤ 2 * alpha_g * s := by positivity
  have hrhs_pos : 0 < m * chi - 2 * alpha_g := by linarith
  have hsum_pos : 0 < (m * chi - 2 * alpha_g) + 2 * alpha_g * s := by linarith
  have hfac_pos : 0 < chi * (m ^ 2 + 4 * alpha_g ^ 2) := mul_pos hchi hden
  have hsq_factor :
      (m * chi - 2 * alpha_g) ^ 2 - (2 * alpha_g * s) ^ 2 =
        ((m * chi - 2 * alpha_g) - 2 * alpha_g * s) *
          ((m * chi - 2 * alpha_g) + 2 * alpha_g * s) := by ring
  constructor
  · intro hsr
    have hgap_pos : 0 < (m * chi - 2 * alpha_g) - 2 * alpha_g * s := by linarith
    have hprod_pos : 0 < chi * (m ^ 2 + 4 * alpha_g ^ 2) * (chi - chi_crit) := by
      rw [← hdiff_id, hsq_factor]
      exact mul_pos hgap_pos hsum_pos
    by_contra hle
    have hnp : chi * (m ^ 2 + 4 * alpha_g ^ 2) * (chi - chi_crit) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hfac_pos) (by linarith [le_of_not_gt hle])
    linarith
  · intro hgt
    have hprod_pos : 0 < ((m * chi - 2 * alpha_g) - 2 * alpha_g * s) *
        ((m * chi - 2 * alpha_g) + 2 * alpha_g * s) := by
      rw [← hsq_factor, hdiff_id]
      exact mul_pos hfac_pos (by linarith)
    by_contra hle
    have hnp : ((m * chi - 2 * alpha_g) - 2 * alpha_g * s) *
        ((m * chi - 2 * alpha_g) + 2 * alpha_g * s) ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg (by linarith [le_of_not_gt hle]) (le_of_lt hsum_pos)
    linarith

/-- **Theorem 3 (Regge Mass-Window Monotonicity):**
For two black hole masses `0 < M_1 < M_2` probing the same gravitational fine-structure
coupling `alpha_g = K_g * M_1 * mu_1 = K_g * M_2 * mu_2` (`0 < K_g`, `0 < mu_2`), prove
strictly **`mu_2 < mu_1`** (supermassive BHs probe strictly lighter boson masses than
stellar-mass BHs). -/
theorem regge_exclusion_window_monotonicity
    (K_g M_1 M_2 mu_1 mu_2 alpha_g : R)
    (hK : 0 < K_g) (hM1 : 0 < M_1) (hM12 : M_1 < M_2) (hmu2 : 0 < mu_2)
    (h1 : alpha_g = K_g * M_1 * mu_1)
    (h2 : alpha_g = K_g * M_2 * mu_2) :
    mu_2 < mu_1 := by
  have heq : K_g * M_1 * mu_1 = K_g * M_2 * mu_2 := by rw [← h1, ← h2]
  have hKM1 : 0 < K_g * M_1 := mul_pos hK hM1
  have hlt : K_g * M_1 * mu_2 < K_g * M_2 * mu_2 := by
    have h12 : K_g * M_1 < K_g * M_2 := mul_lt_mul_of_pos_left hM12 hK
    exact mul_lt_mul_of_pos_right h12 hmu2
  by_contra hle
  have hmul : K_g * M_1 * mu_1 ≤ K_g * M_1 * mu_2 :=
    mul_le_mul_of_nonneg_left (le_of_not_gt hle) (le_of_lt hKM1)
  linarith

end KerrReggePlane

/-! ## §2. Boson-Cloud Annihilation Monochromatic GW Frequency, Drift & Mass Ceiling -/

section BosonCloudGW

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 4 (Monochromatic Boson-Cloud Annihilation Frequency & Gravitational Binding Redshift):**
Under the cleared annihilation frequency relation `2 * n^2 * pi_h * f_GW = mu_c2 * (2 * n^2 - alpha_g^2)`
and twice-Compton benchmark `pi_h * f_2C = mu_c2` (`0 < n`, `0 < pi_h`, `0 < mu_c2`, `0 < alpha_g`):
1. `f_GW < f_2C` strictly (gravitational binding strictly redshifts the monochromatic line),
2. If `alpha_g^2 < 2 * n^2`, then `0 < f_GW`. -/
theorem boson_cloud_annihilation_frequency_binding
    (n pi_h f_GW f_2C mu_c2 alpha_g : R)
    (hn : 0 < n) (hpih : 0 < pi_h) (hmu : 0 < mu_c2) (ha : 0 < alpha_g)
    (hf : 2 * n ^ 2 * pi_h * f_GW = mu_c2 * (2 * n ^ 2 - alpha_g ^ 2))
    (h2C : pi_h * f_2C = mu_c2) :
    f_GW < f_2C ∧ (alpha_g ^ 2 < 2 * n ^ 2 → 0 < f_GW) := by
  have h2n2p : 0 < 2 * n ^ 2 * pi_h := by positivity
  have ha2 : 0 < alpha_g ^ 2 := by positivity
  have hdiff : (2 * n ^ 2 * pi_h) * (f_2C - f_GW) = mu_c2 * alpha_g ^ 2 := by
    calc
      (2 * n ^ 2 * pi_h) * (f_2C - f_GW)
          = 2 * n ^ 2 * (pi_h * f_2C) - 2 * n ^ 2 * pi_h * f_GW := by ring
      _ = 2 * n ^ 2 * mu_c2 - mu_c2 * (2 * n ^ 2 - alpha_g ^ 2) := by rw [h2C, hf]
      _ = mu_c2 * alpha_g ^ 2 := by ring
  have hlt : f_GW < f_2C := by
    have hpos : 0 < mu_c2 * alpha_g ^ 2 := mul_pos hmu ha2
    by_contra hle
    have hnp : (2 * n ^ 2 * pi_h) * (f_2C - f_GW) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt h2n2p) (by linarith [le_of_not_gt hle])
    linarith
  refine ⟨hlt, ?_⟩
  intro hbound
  have hrhs : 0 < mu_c2 * (2 * n ^ 2 - alpha_g ^ 2) := mul_pos hmu (by linarith)
  by_contra hle
  have hnp : (2 * n ^ 2 * pi_h) * f_GW ≤ 0 :=
    mul_nonpos_of_nonneg_of_nonpos (le_of_lt h2n2p) (le_of_not_gt hle)
  linarith

/-- **Theorem 5 (Positive Spin-Up Drift `0 < f_dot_cloud` vs. Spinning-Down Pulsars `f_dot_pulsar < 0`):**
As a boson cloud depletes via GW annihilation (`M_c_dot < 0`), weakening self-gravity yields
`f_dot_cloud = -K_self * M_c_dot` (`0 < K_self`), forcing strictly **`0 < f_dot_cloud`** and
cleanly separating boson clouds from spinning-down pulsars (`f_dot_pulsar < 0 < f_dot_cloud`). -/
theorem boson_cloud_positive_spinup_drift_vs_pulsar
    (K_self M_c_dot f_dot_cloud f_dot_pulsar : R)
    (hK : 0 < K_self) (hMdot : M_c_dot < 0) (hpulsar : f_dot_pulsar < 0)
    (hdrift : f_dot_cloud = -K_self * M_c_dot) :
    0 < f_dot_cloud ∧ f_dot_pulsar < f_dot_cloud := by
  have hneg : 0 < -M_c_dot := by linarith
  have hpos : 0 < f_dot_cloud := by
    have : f_dot_cloud = K_self * (-M_c_dot) := by rw [hdrift]; ring
    rw [this]
    exact mul_pos hK hneg
  exact ⟨hpos, lt_trans hpulsar hpos⟩

/-- **Theorem 6 (Maximum Extracted Cloud Mass Fraction `10 * Delta_M ≤ M`):**
From cleared angular-momentum conservation `m * Delta_M = alpha_g * Delta_chi * M`
(`0 < m`, `0 < M`, `0 ≤ Delta_chi`, `0 < alpha_g`):
1. `Delta_M = 0 ↔ Delta_chi = 0`,
2. Whenever `2 * alpha_g ≤ m` and `5 * Delta_chi ≤ 1`, prove `10 * Delta_M ≤ M`
   (maximum extracted cloud mass fraction `Delta_M / M ≤ 10%`). -/
theorem superradiant_cloud_mass_extraction_ceiling
    (m alpha_g Delta_chi M Delta_M : R)
    (hm : 0 < m) (ha : 0 < alpha_g) (hM : 0 < M) (hdchi_nn : 0 ≤ Delta_chi)
    (hcons : m * Delta_M = alpha_g * Delta_chi * M) :
    (Delta_M = 0 ↔ Delta_chi = 0) ∧
    (2 * alpha_g ≤ m → 5 * Delta_chi ≤ 1 → 10 * Delta_M ≤ M) := by
  refine ⟨⟨?_, ?_⟩, ?_⟩
  · intro h0
    rw [h0, mul_zero] at hcons
    have hmul : Delta_chi * (alpha_g * M) = 0 := by linarith
    have haM : 0 < alpha_g * M := mul_pos ha hM
    exact (mul_eq_zero.mp hmul).resolve_right (ne_of_gt haM)
  · intro h0
    rw [h0, mul_zero, zero_mul] at hcons
    exact (mul_eq_zero.mp hcons).resolve_left (ne_of_gt hm)
  · intro ha_le hd_le
    have h1 : 10 * (m * Delta_M) = (2 * alpha_g) * (5 * Delta_chi) * M := by
      rw [hcons]; ring
    have h2 : (2 * alpha_g) * (5 * Delta_chi) ≤ m * 1 := by
      have ha_nn : 0 ≤ 2 * alpha_g := by linarith
      have hd_nn : 0 ≤ 5 * Delta_chi := by linarith
      calc
        (2 * alpha_g) * (5 * Delta_chi) ≤ m * (5 * Delta_chi) :=
          mul_le_mul_of_nonneg_right ha_le hd_nn
        _ ≤ m * 1 := mul_le_mul_of_nonneg_left hd_le (le_of_lt hm)
    have h3 : m * (10 * Delta_M) ≤ m * M := by
      have h3a := mul_le_mul_of_nonneg_right h2 (le_of_lt hM)
      linarith
    by_contra hgt
    have h4 : m * M < m * (10 * Delta_M) := mul_lt_mul_of_pos_left (lt_of_not_ge hgt) hm
    linarith

end BosonCloudGW

/-! ## §3. Decisive Axion-Free Strong-CP Lock (`#21866`) & Heavy `SU(7)_dark` Immunity -/

section AxionFreeLock

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 7 (QOU Axion-Free Strong-CP Null Lock & Decisive Falsifier):**
Under QOU's `#21866` real-`q` axion-free Strong-CP closure (`N_ULB = 0` ultralight bosons in
the superradiant window), both extracted cloud mass `Delta_M_QOU = N_ULB * Delta_M_1` and
continuous-GW strain `h_0_QOU = N_ULB * h_0_1` vanish identically. Consequently, any
confirmed positive-drift monochromatic detection (`0 < h_0_obs`) strictly falsifies
`h_0_QOU = 0` (`h_0_obs ≠ h_0_QOU`). -/
theorem axion_free_qou_zero_superradiant_gap_and_gw_null
    (N_ULB Delta_M_1 h_0_1 Delta_M_QOU h_0_QOU h_0_obs : R)
    (hno_axion : N_ULB = 0)
    (hM : Delta_M_QOU = N_ULB * Delta_M_1)
    (hh : h_0_QOU = N_ULB * h_0_1) :
    Delta_M_QOU = 0 ∧ h_0_QOU = 0 ∧ (0 < h_0_obs → h_0_obs ≠ h_0_QOU) := by
  have hM0 : Delta_M_QOU = 0 := by rw [hM, hno_axion, zero_mul]
  have hh0 : h_0_QOU = 0 := by rw [hh, hno_axion, zero_mul]
  refine ⟨hM0, hh0, ?_⟩
  intro hpos heq
  rw [hh0] at heq
  linarith

/-- **Theorem 8 (Heavy Confined `SU(7)_dark` Cannot Trigger Superradiance):**
For QOU's confined `#21810` `SU(7)_dark` sector (`m_B ≥ 4.38 GeV`, `alpha_g_dark ~ 10^19 >> m`),
whenever `0 < m`, `m < 2 * alpha_g_dark`, `chi ≤ 1`, and `0 ≤ s`, prove unconditionally
**`¬ (2 * alpha_g_dark * (1 + s) < m * chi)`** (superradiant threshold is algebraically
unreachable for every physical Kerr spin!). -/
theorem su7_dark_heavy_confinement_no_superradiance
    (m alpha_g_dark chi s : R)
    (hm : 0 < m) (hheavy : m < 2 * alpha_g_dark) (hchi : chi ≤ 1) (hs : 0 ≤ s) :
    ¬ (2 * alpha_g_dark * (1 + s) < m * chi) := by
  have ha_pos : 0 < 2 * alpha_g_dark := by linarith
  have h1 : m * chi ≤ m * 1 := mul_le_mul_of_nonneg_left hchi (le_of_lt hm)
  have h2 : 2 * alpha_g_dark * 1 ≤ 2 * alpha_g_dark * (1 + s) :=
    mul_le_mul_of_nonneg_left (by linarith) (le_of_lt ha_pos)
  linarith

end AxionFreeLock

/-! ## §4. Zero-Global-Instance Tier-2 Quarantine Premises & Concrete Model Witness -/

section Tier2QuarantinePremises

/-- Zero-global-instance Tier-2 quarantine premise for stellar-mass high-spin X-ray black holes
(`Cygnus X-1`, `M33 X-7`, `GRS 1915+105`) on the Regge plane (`Baryakhtar+2021`). -/
structure StellarReggeSpinPremise (R : Type*) [CommRing R] [LinearOrder R] where
  m : R
  alpha_g : R
  chi_crit : R
  hm_pos : 0 < m
  ha_pos : 0 < alpha_g
  hregge : (m ^ 2 + 4 * alpha_g ^ 2) * chi_crit = 4 * m * alpha_g

/-- Zero-global-instance Tier-2 quarantine premise for supermassive black hole spin estimates
(`M87*`, `Sgr A*`, `Cardoso+2018`) probing `10^-21` to `10^-17 eV`. -/
structure SMBHReggeSpinPremise (R : Type*) [CommRing R] [LinearOrder R] where
  K_g : R
  M_stellar : R
  M_smbh : R
  mu_stellar : R
  mu_smbh : R
  alpha_g : R
  hK_pos : 0 < K_g
  hMs_pos : 0 < M_stellar
  hM_lt : M_stellar < M_smbh
  hmu_pos : 0 < mu_smbh
  h1 : alpha_g = K_g * M_stellar * mu_stellar
  h2 : alpha_g = K_g * M_smbh * mu_smbh

/-- Zero-global-instance Tier-2 quarantine premise for `LVK O3` all-sky continuous-GW boson-cloud
searches (`50-2000 Hz`, positive-drift discriminator `f_dot_pulsar < 0 < f_dot_cloud`). -/
structure LVKO3BosonCloudSearchPremise (R : Type*) [CommRing R] [LinearOrder R] where
  K_self : R
  M_c_dot : R
  f_dot_cloud : R
  f_dot_pulsar : R
  hK_pos : 0 < K_self
  hMdot_neg : M_c_dot < 0
  hpulsar_neg : f_dot_pulsar < 0
  hdrift : f_dot_cloud = -K_self * M_c_dot

/-- Zero-global-instance Tier-2 quarantine premise for `LISA` continuous-GW & SMBH Regge-plane
forecast sensitivity (`10^-4` to `10^-1 Hz`) against QOU's axion-free `N_ULB = 0` lock. -/
structure LISACWForecastPremise (R : Type*) [CommRing R] [LinearOrder R] where
  N_ULB : R
  Delta_M_1 : R
  h_0_1 : R
  Delta_M_QOU : R
  h_0_QOU : R
  h_0_obs : R
  hno_axion : N_ULB = 0
  hM : Delta_M_QOU = N_ULB * Delta_M_1
  hh : h_0_QOU = N_ULB * h_0_1
  hdet : 0 < h_0_obs

/-- **Theorem 9 (Zero-Global-Instance Tier-2 Quarantine Closure):**
Combining all four explicit Tier-2 quarantine premises yields simultaneously:
1. Bounded stellar Regge spin boundary `0 < chi_crit ≤ 1`,
2. Strict SMBH-vs-stellar mass hierarchy `mu_smbh < mu_stellar`,
3. Opposite-sign positive frequency drift `f_dot_pulsar < f_dot_cloud`,
4. Decisive falsification of QOU's axion-free lock (`h_0_obs ≠ h_0_QOU`) upon any confirmed
   positive-drift detection. -/
theorem superradiance_regge_tier2_quarantine_closure
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (pSt : StellarReggeSpinPremise R)
    (pSM : SMBHReggeSpinPremise R)
    (pLVK : LVKO3BosonCloudSearchPremise R)
    (pLISA : LISACWForecastPremise R) :
    (0 < pSt.chi_crit ∧ pSt.chi_crit ≤ 1) ∧
    pSM.mu_smbh < pSM.mu_stellar ∧
    pLVK.f_dot_pulsar < pLVK.f_dot_cloud ∧
    pLISA.h_0_obs ≠ pLISA.h_0_QOU := by
  have h1 := (regge_plane_spin_down_am_gm_bound pSt.m pSt.alpha_g pSt.chi_crit
    pSt.hm_pos pSt.ha_pos pSt.hregge).1
  have h2 := regge_exclusion_window_monotonicity pSM.K_g pSM.M_stellar pSM.M_smbh
    pSM.mu_stellar pSM.mu_smbh pSM.alpha_g pSM.hK_pos pSM.hMs_pos pSM.hM_lt pSM.hmu_pos
    pSM.h1 pSM.h2
  have h3 := (boson_cloud_positive_spinup_drift_vs_pulsar pLVK.K_self pLVK.M_c_dot
    pLVK.f_dot_cloud pLVK.f_dot_pulsar pLVK.hK_pos pLVK.hMdot_neg pLVK.hpulsar_neg pLVK.hdrift).2
  have h4 := (axion_free_qou_zero_superradiant_gap_and_gw_null pLISA.N_ULB pLISA.Delta_M_1
    pLISA.h_0_1 pLISA.Delta_M_QOU pLISA.h_0_QOU pLISA.h_0_obs
    pLISA.hno_axion pLISA.hM pLISA.hh).2.2 pLISA.hdet
  exact ⟨h1, h2, h3, h4⟩

end Tier2QuarantinePremises

/-- **Theorem 10 (Non-Vacuous Concrete Integer Model Witness):**
Exhibits an explicit integer tuple witnessing AM-GM saturation (`m = 2, alpha_g = 1, chi_crit = 1`),
positive boson-cloud drift opposite to pulsar spin-down, and the `10 * Delta_M ≤ M` mass ceiling. -/
theorem bh_superradiance_regge_model_witness :
    ∃ (m alpha_g chi_crit K_self M_c_dot f_dot_cloud f_dot_pulsar Delta_chi M Delta_M : Int),
      0 < m ∧ 0 < alpha_g ∧ (m ^ 2 + 4 * alpha_g ^ 2) * chi_crit = 4 * m * alpha_g ∧
      chi_crit = 1 ∧ 2 * alpha_g = m ∧
      0 < K_self ∧ M_c_dot < 0 ∧ f_dot_cloud = -K_self * M_c_dot ∧
      f_dot_pulsar < 0 ∧ 0 < f_dot_cloud ∧
      0 < M ∧ 0 ≤ Delta_chi ∧ 5 * Delta_chi ≤ 1 ∧
      m * Delta_M = alpha_g * Delta_chi * M ∧ 10 * Delta_M ≤ M := by
  refine ⟨2, 1, 1, 3, -2, 6, -1, 0, 100, 0, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    decide

end QOU.StandardModel.BlackHoleSuperradianceReggePlaneAndAxionFreeFalsificationBridge
