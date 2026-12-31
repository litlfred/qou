import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Solar `pp`–`CNO` Luminosity Sum Rule, `SNO` Neutral-Current Triangle & Gamow `q_0`-Thermostat Bridge

Pure Stage-`T2` algebraic theorems over `[CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]`
connecting QOU's `#21861` (`pp` fusion), `#21867` (MSW `^8B` survival), `#21820` (`B(^4He)`), and
`#21777` (`Q_n`) to solar neutrino conservation laws and the solar-core Gamow-peak thermostat:

- **§1 (Exact Solar Luminosity–Neutrino Conservation Sum Rule):**
  1. `solar_qeff_mass_binding_identity`: Exact `[CommRing R]` identity
     `4 m_p - m_{^4He} + 2 m_e = B(^4He) - 2 Q_n`.
  2. `bahcall_solar_luminosity_sum_rule_and_pp_cno_closure`: Exact cleared Bahcall luminosity sum
     rule locking `pp` + `CNO` neutrino fluxes directly to `L_⊙ / (4π AU^2)`.
- **§2 (Exact `SNO` `CC` / `ES` / `NC` Active-Flavor Conservation Triangle):**
  3. `sno_cc_es_nc_active_flavor_conversion_triangle`: Model-independent equivalence
     `Φ_CC < Φ_ES ∧ Φ_ES < Φ_NC ↔ 0 < Φ_{μτ}` for `0 < r_ES < 1`.
  4. `sno_survival_probability_complement_identity`: Exact unitarity `P_ee + P_{μτ} = 1` and
     strict active conversion criterion `P_ee < 1 ↔ 0 < Φ_{μτ}`.
- **§3 (Exact Gamow-Peak `T_c`-Scaling, `^8B` Thermometer & `q_0`-Thermostat):**
  5. `gamow_peak_temperature_exponent_and_8B_pp_ratio`: Cleared `3 n = τ - 2`, exact `25/4`
     `^8B`-to-`pp` scaling ratio, and `25×` core-temperature precision amplification.
  6. `gamow_alpha_q0_thermostat_scaling`: Cleared Gamow `α`-tunneling slope `3 c_α = -2 τ < 0`
     and positive QOU substrate slope `S_q = c_α κ_α > 0` under `κ_α < 0`.
- **§4 (Zero-Global-Instance Tier-2 Continuum Quarantine, `fake_retirements = 0`):**
  7. `SolarLuminosityCNOAndSNOContinuumPremise` & `conditional_solar_luminosity_cno_and_sno_consistency`.
-/

namespace QOU.Nuclear.SolarLuminosityCNOAndSNONeutralCurrentBridge

/-! ### §1. Exact Solar Luminosity–Neutrino Conservation Sum Rule -/

/-- **Theorem 1 (Exact Solar Fusion Energy Release `Q_eff = B(^4He) - 2 Q_n`):**
For `4 p + 2 e^- → ^4He + 2 ν_e + Q_eff`, with `m_{^4He} = 2 m_p + 2 m_n - B_He4` and free-neutron
beta endpoint `Q_n = m_n - m_p - m_e`, the net thermal energy per `^4He` nucleus equals
`B_He4 - 2 Q_n` identically in any commutative ring. -/
theorem solar_qeff_mass_binding_identity
    {R : Type*} [CommRing R]
    (m_p m_n m_e m_He4 B_He4 Q_n Q_eff : R)
    (hmHe : m_He4 = 2 * m_p + 2 * m_n - B_He4)
    (hQn : Q_n = m_n - m_p - m_e)
    (hQeff : Q_eff = 4 * m_p - m_He4 + 2 * m_e) :
    Q_eff = B_He4 - 2 * Q_n := by
  rw [hQeff, hmHe, hQn]
  ring

/-- **Theorem 2 (Bahcall Solar Luminosity–Neutrino Sum Rule & `pp` + `CNO` Closure):**
Writing the cleared Bahcall thermal energy flux per channel as
`2 K_pp = (Q_eff - 2 E_pp) Φ_pp` and `2 K_CNO = (Q_eff - 2 E_CNO) Φ_CNO` with total solar constant
`K_sun = K_pp + K_CNO` (`K_sun > 0`), the normalized luminosity fractions `f_pp * K_sun = K_pp` and
`f_CNO * K_sun = K_CNO` satisfy `f_pp + f_CNO = 1` identically, and any positive CNO contribution
(`0 < K_CNO`) strictly implies `K_pp < K_sun` and `f_pp < 1`. -/
theorem bahcall_solar_luminosity_sum_rule_and_pp_cno_closure
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (Q_eff E_pp E_cno Phi_pp Phi_cno K_pp K_cno K_sun f_pp f_cno : R)
    (hKsun : 0 < K_sun) (hKcno : 0 < K_cno)
    (h_pp : 2 * K_pp = (Q_eff - 2 * E_pp) * Phi_pp)
    (h_cno : 2 * K_cno = (Q_eff - 2 * E_cno) * Phi_cno)
    (h_sum : K_sun = K_pp + K_cno)
    (hf_pp : f_pp * K_sun = K_pp)
    (hf_cno : f_cno * K_sun = K_cno) :
    2 * K_sun = (Q_eff - 2 * E_pp) * Phi_pp + (Q_eff - 2 * E_cno) * Phi_cno ∧
    f_pp + f_cno = 1 ∧
    K_pp < K_sun ∧
    0 < f_cno ∧
    f_pp < 1 := by
  have hbahcall : 2 * K_sun = (Q_eff - 2 * E_pp) * Phi_pp + (Q_eff - 2 * E_cno) * Phi_cno := by
    linear_combination 2 * h_sum + h_pp + h_cno
  have hf_sum_mul : (f_pp + f_cno) * K_sun = 1 * K_sun := by
    linear_combination hf_pp + hf_cno - h_sum
  have hf_sum : f_pp + f_cno = 1 := by nlinarith
  have hfcno_pos : 0 < f_cno := by nlinarith
  exact ⟨hbahcall, hf_sum, by linarith, hfcno_pos, by linarith⟩

/-! ### §2. Exact `SNO` Charged-Current / Elastic-Scattering / Neutral-Current Triangle -/

/-- **Theorem 3 (Model-Independent `SNO` Active-Flavor Conversion Triangle):**
With `Φ_CC = Φ_e`, `Φ_NC = Φ_e + Φ_mutau`, and `Φ_ES = Φ_e + r_ES * Φ_mutau` for neutral-to-charged
elastic-scattering cross-section ratio `0 < r_ES < 1`:
1. Exact cleared proportions `Φ_ES - Φ_CC = r_ES * (Φ_NC - Φ_CC)` and
   `Φ_NC - Φ_ES = (1 - r_ES) * (Φ_NC - Φ_CC)`,
2. Strictly model-independent equivalence `(Φ_CC < Φ_ES ∧ Φ_ES < Φ_NC) ↔ 0 < Φ_mutau`. -/
theorem sno_cc_es_nc_active_flavor_conversion_triangle
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (Phi_e Phi_mutau r_ES Phi_CC Phi_ES Phi_NC : R)
    (hr_pos : 0 < r_ES) (hr_lt1 : r_ES < 1)
    (hCC : Phi_CC = Phi_e)
    (hES : Phi_ES = Phi_e + r_ES * Phi_mutau)
    (hNC : Phi_NC = Phi_e + Phi_mutau) :
    Phi_ES - Phi_CC = r_ES * (Phi_NC - Phi_CC) ∧
    Phi_NC - Phi_ES = (1 - r_ES) * (Phi_NC - Phi_CC) ∧
    ((Phi_CC < Phi_ES ∧ Phi_ES < Phi_NC) ↔ 0 < Phi_mutau) := by
  have h1 : Phi_ES - Phi_CC = r_ES * (Phi_NC - Phi_CC) := by
    rw [hCC, hES, hNC]; ring
  have h2 : Phi_NC - Phi_ES = (1 - r_ES) * (Phi_NC - Phi_CC) := by
    rw [hCC, hES, hNC]; ring
  refine ⟨h1, h2, ?_⟩
  constructor
  · intro ⟨hCE, _⟩
    have hpos : 0 < r_ES * Phi_mutau := by linarith
    nlinarith
  · intro hmutau
    have h1mr : 0 < 1 - r_ES := sub_pos.mpr hr_lt1
    have hp1 : 0 < r_ES * Phi_mutau := mul_pos hr_pos hmutau
    have hp2 : 0 < (1 - r_ES) * Phi_mutau := mul_pos h1mr hmutau
    constructor <;> linarith

/-- **Theorem 4 (`SNO` Active-Flavor Unitarity `P_ee + P_mutau = 1`):**
For total active flux `Φ_NC = Φ_e + Φ_mutau > 0` with cleared survival probabilities
`Φ_NC * P_ee = Φ_e` and `Φ_NC * P_mutau = Φ_mutau`, we have `P_ee + P_mutau = 1` identically and
`P_ee < 1 ↔ 0 < Φ_mutau`. -/
theorem sno_survival_probability_complement_identity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (Phi_e Phi_mutau Phi_NC P_ee P_mutau : R)
    (hNC_pos : 0 < Phi_NC)
    (hNC : Phi_NC = Phi_e + Phi_mutau)
    (hPee : Phi_NC * P_ee = Phi_e)
    (hPmt : Phi_NC * P_mutau = Phi_mutau) :
    P_ee + P_mutau = 1 ∧ (P_ee < 1 ↔ 0 < Phi_mutau) := by
  have hsum_mul : Phi_NC * (P_ee + P_mutau) = Phi_NC * 1 := by
    linear_combination hPee + hPmt - hNC
  have hsum : P_ee + P_mutau = 1 := by nlinarith
  refine ⟨hsum, ?_⟩
  constructor
  · intro hlt
    have hpmt : 0 < P_mutau := by linarith
    nlinarith
  · intro hpos
    have hpmt : 0 < P_mutau := by nlinarith
    linarith

/-! ### §3. Exact Gamow-Peak `T_c`-Scaling, `^8B` Thermometer & `q_0`-Thermostat -/

/-- **Theorem 5 (Gamow-Peak `T_c` Exponent, Exact `25/4` `^8B`/`pp` Ratio & `25×` Thermometer):**
1. Cleared Gamow temperature exponent `3 n = τ - 2` strictly increases with `τ`,
2. With `^8B` scaling `n_8B = 25` and `pp` scaling `n_pp = 4`, the sensitivity ratio `R_8B_pp`
   (`4 * R_8B_pp = 25`) strictly exceeds `6`,
3. Under `25 * dlnTc = dlnPhi8B`, bounding `|dlnPhi8B| ≤ eps` pins core temperature `25×` more
   tightly (`-eps ≤ 25 * dlnTc ≤ eps`). -/
theorem gamow_peak_temperature_exponent_and_8B_pp_ratio
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (tau1 tau2 n1 n2 R_8B_pp dlnTc dlnPhi8B eps : R)
    (htau : tau1 < tau2)
    (hn1 : 3 * n1 = tau1 - 2)
    (hn2 : 3 * n2 = tau2 - 2)
    (hR : 4 * R_8B_pp = 25)
    (hTh : 25 * dlnTc = dlnPhi8B)
    (hlo : -eps ≤ dlnPhi8B) (hhi : dlnPhi8B ≤ eps) :
    n1 < n2 ∧
    (6 : R) < R_8B_pp ∧
    -eps ≤ 25 * dlnTc ∧ 25 * dlnTc ≤ eps := by
  exact ⟨by linarith, by linarith, by linarith, by linarith⟩

/-- **Theorem 6 (Gamow-Peak `α`-Tunneling & QOU `q_0`-Thermostat Sign-Lock):**
For any positive Gamow parameter `τ > 0`, cleared Coulomb-barrier elasticity `3 c_α = -2 τ` is
strictly negative (`c_α < 0`). Combined with QOU's locked negative `κ_α < 0`, the solar-core
substrate sensitivity `S_q = c_α * κ_α` is strictly positive (`0 < S_q`): increasing `q` reduces
`α_em`, lowers the Coulomb barrier, and increases fusion tunneling. -/
theorem gamow_alpha_q0_thermostat_scaling
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (tau c_alpha kappa_alpha S_q : R)
    (htau : 0 < tau) (hka : kappa_alpha < 0)
    (hc : 3 * c_alpha = -(2 * tau))
    (hSq : S_q = c_alpha * kappa_alpha) :
    c_alpha < 0 ∧ 0 < S_q := by
  have hc_neg : c_alpha < 0 := by linarith
  have hSq_pos : 0 < S_q := by
    rw [hSq]
    exact mul_pos_of_neg_of_neg hc_neg hka
  exact ⟨hc_neg, hSq_pos⟩

/-! ### §4. Zero-Global-Instance Tier-2 Continuum Quarantine (`fake_retirements = 0`) -/

/-- Explicit Tier-2 quarantine premise bundling `Borexino 2018/2020/2022` (`pp`, `^7Be`, `pep`,
`^8B`, `CNO` `6.7^{+2.0}_{-0.8} × 10^8 cm^-2 s^-1`), `SNO 2013` combined `Φ_NC = 5.25 ± 0.16 × 10^6`,
and the open `B16-GS98` (HZ) vs `B16-AGSS09` (LZ) Solar Abundance Problem (`Vinyoles et al. 2017`).
Zero global instances are declared (`fake_retirements = 0`). -/
structure SolarLuminosityCNOAndSNOContinuumPremise (R : Type*) [CommRing R] [LinearOrder R] where
  Phi_CNO_LZ : R
  Phi_CNO_HZ : R
  Phi_CNO_Borexino : R
  Phi_CC_SNO : R
  Phi_ES_SNO : R
  Phi_NC_SNO : R
  hz_gt_lz : Phi_CNO_LZ < Phi_CNO_HZ
  borexino_above_lz : Phi_CNO_LZ < Phi_CNO_Borexino
  sno_hierarchy : Phi_CC_SNO < Phi_ES_SNO ∧ Phi_ES_SNO < Phi_NC_SNO

/-- **Theorem 7 (Conditional Solar CNO Preference & `SNO` Flavor-Conversion Consistency):**
Under `SolarLuminosityCNOAndSNOContinuumPremise`, `SNO` strictly separates `Φ_CC < Φ_NC` while
`Borexino`'s CNO flux strictly exceeds the low-metallicity `AGSS09` prediction. -/
theorem conditional_solar_luminosity_cno_and_sno_consistency
    {R : Type*} [CommRing R] [LinearOrder R]
    (P : SolarLuminosityCNOAndSNOContinuumPremise R) :
    P.Phi_CC_SNO < P.Phi_NC_SNO ∧ P.Phi_CNO_LZ < P.Phi_CNO_Borexino :=
  ⟨lt_trans P.sno_hierarchy.1 P.sno_hierarchy.2, P.borexino_above_lz⟩

end QOU.Nuclear.SolarLuminosityCNOAndSNONeutralCurrentBridge
