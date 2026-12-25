import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

/-!
# Wave-13 Zero-Fit Primordial Cosmology: Relic Neutrinos ($N_{\mathrm{eff}}, \Omega_\nu h^2$), Saha/Peebles Recombination ($z_*$) & CMB/BAO Acoustic Scale ($r_s, 100\theta_*$)

Pure Stage-T2 `[CommRing R]` / `[IsStrictOrderedRing K]` formalization connecting QOU's
zero-fit particle-physics stack (`#18999` baryogenesis `η_B`, `#18964` BBN `Y_p`, `#18987`
neutrino mass sum `Σm_ν(NO) = 59.27 meV`, `#18946` `G_F`, `#18950`/`#18978` Form C `1/α`,
`m_e`, `E_I^H`, `σ_T`, and `#18974` `G_N / M_Pl`) to precision primordial cosmology
(`fitted_parameters = 0`, `selected = "none"`):

1. **Exact Entropy Conservation & Neutrino Decoupling:**
   - `e^+ e^-` annihilation transfer `g_{*S}^{before} = 11/2 -> g_{*S}^{after} = 2`,
     exact `(T_γ / T_ν)^3 = 11/4` (`T_γ > 1.4 T_ν`), exact `n_{ν,0}/n_{γ,0} = 3/11` per flavor,
     decoupling DOF `g_*^{dec} = 43/4`, radiation DOF `g_*^{rad}(N_eff)`, and decoupling scale
     `T_dec^3 = c_H / (c_wk G_F^2 M_Pl)`.
2. **Relic Neutrino Mass Density `Ω_ν h^2`:**
   - Monotonicity `0 < Σm_ν(NO) < Σm_ν(IO) -> 0 < Ω_ν h^2(NO) < Ω_ν h^2(IO)` and rational
     verification of QOU's NO (`59.27 meV`) vs IO (`100.30 meV`) against DESI 2024 (`< 72 meV`)
     and Planck 2018 (`< 120 meV`).
3. **Saha / Peebles 3-Level Recombination & CMB/BAO Acoustic Horizon:**
   - Reduced-mass hydrogen binding energy `E_I^H`, Lyman-α `(3/4) E_I^H` splitting, Saha root
     containment `0 < X_e < 1` & half-ionization `X_e = 1/2 <-> S = 1/2`, Peebles inhibition
     bottleneck `0 < C_P < 1`, baryon-photon sound speed `0 < c_s^2 < 1/3` and baryon-loading
     monotonicity, baryon drag lag `dτ < dτ_d` when `R_b < 1`, and acoustic angle monotonicity.

Paired with the 105/85-dps `flint.arb` certified producer & witness:
- `computations/standard_model/cosmology_relic_neutrino_and_recombination_bridge_probe.py`
- `computations/standard_model/cosmology-relic-neutrino-and-recombination-bridge.witness.json`
-/

namespace QOU.StandardModel.CosmologyRelicNeutrinoAndRecombinationBridge

section CommRingIdentities

variable {R : Type*} [CommRing R]

/-- **Theorem 1 (Exact `e^+ e^-` Entropy Transfer Degrees of Freedom `11/2 -> 2`):**
Before `e^+ e^-` annihilation (`T > m_e`), photons (`2`) and `e^\pm` (`4`, Fermi weight `7/8`)
give `8 g_before = 8*2 + 7*4 = 44`, i.e. `2 g_before = 11`; after annihilation `g_after = 2`,
yielding the exact entropy ratio `4 g_before = 11 g_after`. -/
theorem epem_entropy_dof_exact_before_and_after
    (g_before g_after : R)
    (hb : 8 * g_before = 8 * (2 : R) + 7 * (4 : R))
    (ha : g_after = 2) :
    8 * g_before = 44 ∧ 8 * g_before = 22 * g_after := by
  constructor
  · linear_combination hb
  · linear_combination hb - 22 * ha

/-- **Theorem 2 (Exact `e^+ e^-` Reheating Temperature Cube Ratio `(T_γ / T_ν)^3 = 11/4`):**
Comoving entropy conservation `g_before * T_ν^3 = g_after * T_γ^3` with `4 * g_before = 11 * g_after`
yields `g_after * (4 * T_γ^3) = g_after * (11 * T_ν^3)` over any `[CommRing R]`. -/
theorem epem_reheating_temperature_cube_ratio
    (g_before g_after Tgamma Tnu : R)
    (hcons : g_before * Tnu ^ 3 = g_after * Tgamma ^ 3)
    (hratio : 4 * g_before = 11 * g_after) :
    g_after * (4 * Tgamma ^ 3) = g_after * (11 * Tnu ^ 3) := by
  linear_combination -4 * hcons + Tnu ^ 3 * hratio

/-- **Theorem 3 (Exact Relic Neutrino-to-Photon Number Ratio `n_{ν,0} / n_{γ,0} = 3/11` per Flavor):**
For one active neutrino flavor (`ν_i + ν̄_i`, Fermi factor `3/4`), `4 * n_ν = 3 * C * T_ν^3` and
`n_γ = C * T_γ^3`. Combined with `4 * T_γ^3 = 11 * T_ν^3`, `ζ(3)` and `π^2` cancel identically,
yielding `4 * (11 * n_ν) = 4 * (3 * n_γ)` (and `11 * n_ν = 3 * n_γ` upon cancelling `4`). -/
theorem relic_neutrino_to_photon_number_ratio_3_11
    (C Tgamma Tnu n_gamma n_nu : R)
    (hg : n_gamma = C * Tgamma ^ 3)
    (hn : 4 * n_nu = 3 * C * Tnu ^ 3)
    (hT : 4 * Tgamma ^ 3 = 11 * Tnu ^ 3) :
    4 * (11 * n_nu) = 4 * (3 * n_gamma) := by
  linear_combination 11 * hn - 12 * hg - 3 * C * hT

/-- **Theorem 4 (Exact Neutrino-Decoupling Relativistic DOF `g_*^{dec} = 43/4 = 10.75`):**
At `T ~ 1 MeV`, photons (`2`), `e^\pm` (`4`), and `3` active neutrino species (`6`) yield
`8 * g_dec = 8*2 + 7*(4 + 6) = 86`, equivalently `4 * g_dec = 43` (times 2). -/
theorem neutrino_decoupling_dof_43_4
    (g_dec : R)
    (hdec : 8 * g_dec = 8 * (2 : R) + 7 * (4 + 6 : R)) :
    8 * g_dec = 86 := by
  linear_combination hdec

/-- **Theorem 5 (Radiation Energy Density DOF Linearity in `N_eff`):**
Writing `r4 = (4/11)^{4/3}`, `4 * g_rad = 8 + 7 * N_eff * r4` implies the exact linear
response `4 * (g_rad2 - g_rad1) = 7 * (N_eff2 - N_eff1) * r4`. -/
theorem radiation_dof_neff_cleared_identity
    (r4 Neff1 Neff2 g_rad1 g_rad2 : R)
    (h1 : 4 * g_rad1 = 8 + 7 * Neff1 * r4)
    (h2 : 4 * g_rad2 = 8 + 7 * Neff2 * r4) :
    4 * (g_rad2 - g_rad1) = 7 * (Neff2 - Neff1) * r4 := by
  linear_combination h2 - h1

/-- **Theorem 6 (Neutrino Decoupling Scale `T_dec^3 = c_H / (c_wk G_F^2 M_Pl)`):**
Equating weak interaction rate `Γ_wk = c_wk G_F^2 T^5` to Hubble rate `M_Pl * H = c_H * T^2`
gives `T^2 * (c_wk G_F^2 M_Pl T^3) = T^2 * c_H`. -/
theorem neutrino_decoupling_scale_cleared_identity
    (c_wk c_H GF M_Pl T Gamma_wk H : R)
    (hG : Gamma_wk = c_wk * GF ^ 2 * T ^ 5)
    (hH : M_Pl * H = c_H * T ^ 2)
    (heq : Gamma_wk = H) :
    T ^ 2 * (c_wk * GF ^ 2 * M_Pl * T ^ 3) = T ^ 2 * c_H := by
  linear_combination -M_Pl * hG + hH + M_Pl * heq

/-- **Theorem 7 (Reduced-Mass Hydrogen Ground-State Binding Energy Identity):**
From `2 * E_I = alpha^2 * m_e * c^2` and `(R_pm + 1) * E_I_H = R_pm * E_I` (`R_pm = m_p / m_e`),
`2 * (R_pm + 1) * E_I_H = R_pm * alpha^2 * m_e * c^2`. -/
theorem hydrogen_reduced_mass_ionization_identity
    (alpha me c R_pm E_I E_I_H : R)
    (hEI : 2 * E_I = alpha ^ 2 * me * c ^ 2)
    (hred : (R_pm + 1) * E_I_H = R_pm * E_I) :
    2 * (R_pm + 1) * E_I_H = R_pm * alpha ^ 2 * me * c ^ 2 := by
  linear_combination 2 * hred + R_pm * hEI

/-- **Theorem 8 (Exact Lyman-α & `n = 2` Binding Energy Partition):**
From `4 * E_2s = 3 * E_I_H` and `4 * E_B2 = E_I_H`, `4 * (E_2s + E_B2) = 4 * E_I_H`. -/
theorem lyman_alpha_three_quarter_energy_identity
    (E_I_H E_2s E_B2 : R)
    (h2s : 4 * E_2s = 3 * E_I_H)
    (hB2 : 4 * E_B2 = E_I_H) :
    4 * (E_2s + E_B2) = 4 * E_I_H := by
  linear_combination h2s + hB2

/-- **Theorem 9 (Baryon-Photon Fluid Sound Speed Cleared-Denominator Identity):**
From `3 * (1 + R_b) * cs_sq = 1` and `4 * Om_g * R_b = 3 * Om_b * a`,
`(4 * Om_g + 3 * Om_b * a) * (3 * cs_sq) = 4 * Om_g`. -/
theorem baryon_photon_sound_speed_cleared_identity
    (Om_g Om_b a R_b cs_sq : R)
    (hcs : 3 * (1 + R_b) * cs_sq = 1)
    (hRb : 4 * Om_g * R_b = 3 * Om_b * a) :
    (4 * Om_g + 3 * Om_b * a) * (3 * cs_sq) = 4 * Om_g := by
  linear_combination 4 * Om_g * hcs - 3 * cs_sq * hRb

end CommRingIdentities

/-- **Theorem 10 (QOU Pure Zero-Fit Neutrino Mass Sums vs DESI 2024 `< 72 meV` & Planck 2018 `< 120 meV`):**
Pure rational certificate for `#18987`'s `QOU_pure_seesaw_LR_k14_ribbon_q0_x_F3_markov` sums:
- Normal Ordering (`59.271 meV < 59.272 meV`) strictly clears BOTH DESI 2024 (`72 meV`) and Planck 2018 (`120 meV`).
- Inverted Ordering (`100.303 meV > 100.30 meV`) clears Planck 2018 (`120 meV`) but is strictly excluded by DESI 2024 (`72 meV`). -/
theorem qou_neutrino_mass_sum_desi_planck_rational_bounds :
    ((59272 : ℚ) / 1000 < 72 ∧ (72 : ℚ) < (10030 : ℚ) / 100 ∧ (10031 : ℚ) / 100 < 120)
    ∧ ((14 : ℚ) / 10) ^ 3 < (11 : ℚ) / 4 := by
  refine ⟨⟨?_, ?_, ?_⟩, ?_⟩ <;> norm_num

section OrderedRingTheorems

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Theorem 11 (Strict `e^+ e^-` Reheating Hierarchy `T_ν < 1.4 T_ν < T_γ` & Exact `11 n_ν = 3 n_γ`):**
Over any ordered ring, `4 * T_γ^3 = 11 * T_ν^3` with `T_ν > 0, T_γ > 0` forces `T_ν < T_γ`,
and cancels `4` from Theorem 3 to give `11 * n_ν = 3 * n_γ` and `0 < n_ν < n_γ`. -/
theorem epem_reheating_strict_temperature_hierarchy
    (C Tgamma Tnu n_gamma n_nu : K)
    (hTnu : 0 < Tnu) (hTg : 0 < Tgamma) (hng : 0 < n_gamma)
    (hg : n_gamma = C * Tgamma ^ 3)
    (hn : 4 * n_nu = 3 * C * Tnu ^ 3)
    (hT : 4 * Tgamma ^ 3 = 11 * Tnu ^ 3) :
    Tnu < Tgamma ∧ 11 * n_nu = 3 * n_gamma ∧ 0 < n_nu ∧ n_nu < n_gamma := by
  have hTnu3 : 0 < Tnu ^ 3 := by positivity
  have hlt3 : Tnu ^ 3 < Tgamma ^ 3 := by linarith
  have hTlt : Tnu < Tgamma := by
    by_contra hge
    push_neg at hge
    have hpow : Tgamma ^ 3 ≤ Tnu ^ 3 := by
      have h1 : 0 ≤ Tnu - Tgamma := by linarith
      have h2 : Tnu ^ 3 - Tgamma ^ 3 = (Tnu - Tgamma) * (Tnu ^ 2 + Tnu * Tgamma + Tgamma ^ 2) := by ring
      have h3 : 0 ≤ Tnu ^ 2 + Tnu * Tgamma + Tgamma ^ 2 := by positivity
      have h4 : 0 ≤ (Tnu - Tgamma) * (Tnu ^ 2 + Tnu * Tgamma + Tgamma ^ 2) := mul_nonneg h1 h3
      linarith
    linarith
  have hnum4 := relic_neutrino_to_photon_number_ratio_3_11 C Tgamma Tnu n_gamma n_nu hg hn hT
  have hnum : 11 * n_nu = 3 * n_gamma := by linarith
  refine ⟨hTlt, hnum, by linarith, by linarith⟩

/-- **Theorem 12 (Radiation Energy DOF Strictly Increases with `N_eff`):**
Since `(4/11)^{4/3} > 0`, the QED finite-temperature & incomplete-decoupling shift
`N_eff = 3.044 > 3` strictly increases `g_*^{rad}`. -/
theorem radiation_dof_increases_with_neff
    (r4 Neff1 Neff2 g_rad1 g_rad2 : K)
    (hr4 : 0 < r4) (hN : Neff1 < Neff2)
    (h1 : 4 * g_rad1 = 8 + 7 * Neff1 * r4)
    (h2 : 4 * g_rad2 = 8 + 7 * Neff2 * r4) :
    g_rad1 < g_rad2 := by
  have hdiff := radiation_dof_neff_cleared_identity r4 Neff1 Neff2 g_rad1 g_rad2 h1 h2
  have hrhs : 0 < 7 * (Neff2 - Neff1) * r4 := by
    have hsub : 0 < Neff2 - Neff1 := by linarith
    positivity
  linarith

/-- **Theorem 13 (Strict Monotonicity of Cosmological Neutrino Density `Ω_ν h^2` in `Σ m_ν`):**
For conversion mass `m_conv > 0`, `0 < Σm_ν(NO) < Σm_ν(IO)` forces `0 < Ω_ν h^2(NO) < Ω_ν h^2(IO)`. -/
theorem neutrino_mass_density_strict_ordering
    (m_conv sum_NO sum_IO Om_NO Om_IO : K)
    (hm : 0 < m_conv) (hNO : 0 < sum_NO) (hlt : sum_NO < sum_IO)
    (heq1 : m_conv * Om_NO = sum_NO)
    (heq2 : m_conv * Om_IO = sum_IO) :
    0 < Om_NO ∧ Om_NO < Om_IO := by
  have h1 : 0 < Om_NO := by nlinarith
  have h2 : Om_NO < Om_IO := by
    have hdiff : m_conv * (Om_IO - Om_NO) = sum_IO - sum_NO := by linear_combination heq2 - heq1
    nlinarith
  exact ⟨h1, h2⟩

/-- **Theorem 14 (Saha Ionization Quadratic Containment `0 < X_e < 1` & Exact Half-Ionization Locus):**
For any positive Saha right-hand side `S > 0` and positive root `X_e > 0` satisfying
`X_e^2 + S * X_e = S`, we have `X_e < 1`; moreover `2 * X_e = 1 ↔ 2 * S = 1`. -/
theorem saha_quadratic_root_unit_interval
    (S Xe : K)
    (hS : 0 < S) (hXe : 0 < Xe)
    (hsaha : Xe ^ 2 + S * Xe = S) :
    Xe < 1 ∧ (2 * Xe = 1 ↔ 2 * S = 1) := by
  have hlt1 : Xe < 1 := by
    have h1 : S * (1 - Xe) = Xe ^ 2 := by linear_combination -hsaha
    have h2 : 0 < Xe ^ 2 := by positivity
    nlinarith
  constructor
  · exact hlt1
  · constructor
    · intro hhalf
      linear_combination -4 * hsaha + (2 * Xe + 1) * hhalf + 2 * S * hhalf
    · intro hShalf
      have hq : (2 * Xe - 1) * (2 * Xe + 2) = 0 := by
        linear_combination 4 * hsaha + (2 - 2 * Xe) * hShalf
      have hpos : 0 < 2 * Xe + 2 := by linarith
      nlinarith

/-- **Theorem 15 (Peebles 3-Level Inhibition Bottleneck `0 < C_P < 1`):**
Whenever `Λ_{2s->1s} > 0`, `Λ_α > 0`, and `β_B > 0`, the Peebles inhibition factor
`C_P = (Λ_{2s} + Λ_α) / (Λ_{2s} + Λ_α + β_B)` lies strictly in `(0, 1)`, rigorously delaying
recombination below Saha equilibrium. -/
theorem peebles_inhibition_factor_unit_interval
    (Lam_2s Lam_alpha beta_B C_P : K)
    (h2s : 0 < Lam_2s) (halp : 0 < Lam_alpha) (hbeta : 0 < beta_B)
    (hCP : (Lam_2s + Lam_alpha + beta_B) * C_P = Lam_2s + Lam_alpha) :
    0 < C_P ∧ C_P < 1 := by
  have hnum : 0 < Lam_2s + Lam_alpha := by linarith
  have hden : 0 < Lam_2s + Lam_alpha + beta_B := by linarith
  constructor
  · nlinarith
  · have hdiff : (Lam_2s + Lam_alpha + beta_B) * (1 - C_P) = beta_B := by
      linear_combination -hCP
    nlinarith

/-- **Theorem 16 (Baryon-Photon Sound Speed Strict Bounds `0 < c_s^2 < 1/3` & Loading Monotonicity):**
For positive baryon-to-photon momentum ratio `R_b > 0`, baryon loading strictly reduces the sound
speed below `1/√3` (`0 < 3 c_s^2 < 1`), and increasing `R_b1 < R_b2` strictly decreases `c_s^2`. -/
theorem baryon_photon_sound_speed_strict_bounds
    (R_b1 R_b2 cs_sq1 cs_sq2 : K)
    (hR1 : 0 < R_b1) (hRlt : R_b1 < R_b2)
    (h1 : 3 * (1 + R_b1) * cs_sq1 = 1)
    (h2 : 3 * (1 + R_b2) * cs_sq2 = 1) :
    0 < cs_sq1 ∧ 3 * cs_sq1 < 1 ∧ cs_sq2 < cs_sq1 := by
  have hd1 : 0 < 1 + R_b1 := by linarith
  have hd2 : 0 < 1 + R_b2 := by linarith
  have hcs1_pos : 0 < cs_sq1 := by nlinarith
  have hcs2_pos : 0 < cs_sq2 := by nlinarith
  have hlt_third : 3 * cs_sq1 < 1 := by
    have hdiff : 1 - 3 * cs_sq1 = 3 * R_b1 * cs_sq1 := by linear_combination -h1
    have hrhs : 0 < 3 * R_b1 * cs_sq1 := by positivity
    linarith
  have hmono : cs_sq2 < cs_sq1 := by
    have hdiff : 3 * (1 + R_b1) * (cs_sq1 - cs_sq2) = 3 * (R_b2 - R_b1) * cs_sq2 := by
      linear_combination h1 - h2
    have hrhs : 0 < 3 * (R_b2 - R_b1) * cs_sq2 := by
      have hsub : 0 < R_b2 - R_b1 := by linarith
      positivity
    nlinarith
  exact ⟨hcs1_pos, hlt_third, hmono⟩

/-- **Theorem 17 (Baryon Drag Optical Depth Dominates Photon Optical Depth when `R_b < 1`, & Acoustic Angle Monotonicity):**
1. Since `R_b * dtau_d = dtau`, whenever `0 < R_b < 1` and `dtau > 0` (as holds at recombination
   where `R_b(z_*) ≈ 0.62`), `dtau < dtau_d` — proving baryons remain coupled slightly past photon
   last scattering (`z_d < z_*`, hence `r_s(z_*) < r_s(z_d)`).
2. For fixed comoving angular diameter distance `D_M > 0`, `r_s1 < r_s2` implies `theta_1 < theta_2`. -/
theorem drag_epoch_lag_and_acoustic_angle_monotone
    (R_b dtau dtau_d DM rs1 rs2 theta1 theta2 : K)
    (hRpos : 0 < R_b) (hRlt1 : R_b < 1) (hdtau : 0 < dtau)
    (hdrag : R_b * dtau_d = dtau)
    (hDM : 0 < DM) (hrslt : rs1 < rs2)
    (ht1 : DM * theta1 = rs1) (ht2 : DM * theta2 = rs2) :
    dtau < dtau_d ∧ theta1 < theta2 := by
  have hdtau_d_pos : 0 < dtau_d := by nlinarith
  have hlag : dtau < dtau_d := by
    have hdiff : dtau_d - dtau = (1 - R_b) * dtau_d := by linear_combination hdrag
    have hrhs : 0 < (1 - R_b) * dtau_d := mul_pos (by linarith) hdtau_d_pos
    linarith
  have htheta : theta1 < theta2 := by
    have hdiff : DM * (theta2 - theta1) = rs2 - rs1 := by linear_combination ht2 - ht1
    nlinarith
  exact ⟨hlag, htheta⟩

/-- **Theorem 18 (Wave-13 Synthesis — Primordial Cosmology, Relic Neutrinos & Recombination):**
Packages the core structural theorems of Wave-13 over any `[CommRing K] [LinearOrder K] [IsStrictOrderedRing K]`:
1. `e^+ e^-` reheating hierarchy `T_ν < T_γ` and exact `11 n_ν = 3 n_γ`,
2. Peebles 3-level inhibition bottleneck `0 < C_P < 1`,
3. Baryon-photon sound speed `0 < 3 c_s^2 < 1`, and
4. Baryon drag lag `dτ < dτ_d` when `0 < R_b < 1`. -/
theorem wave13_primordial_cosmology_synthesis
    (C Tgamma Tnu n_gamma n_nu : K)
    (Lam_2s Lam_alpha beta_B C_P : K)
    (R_b cs_sq dtau dtau_d : K)
    (hTnu : 0 < Tnu) (hTg : 0 < Tgamma) (hng : 0 < n_gamma)
    (hg : n_gamma = C * Tgamma ^ 3)
    (hn : 4 * n_nu = 3 * C * Tnu ^ 3)
    (hT : 4 * Tgamma ^ 3 = 11 * Tnu ^ 3)
    (h2s : 0 < Lam_2s) (halp : 0 < Lam_alpha) (hbeta : 0 < beta_B)
    (hCP : (Lam_2s + Lam_alpha + beta_B) * C_P = Lam_2s + Lam_alpha)
    (hRpos : 0 < R_b) (hRlt1 : R_b < 1)
    (hcs : 3 * (1 + R_b) * cs_sq = 1)
    (hdtau : 0 < dtau) (hdrag : R_b * dtau_d = dtau) :
    (Tnu < Tgamma ∧ 11 * n_nu = 3 * n_gamma)
    ∧ (0 < C_P ∧ C_P < 1)
    ∧ (0 < cs_sq ∧ 3 * cs_sq < 1)
    ∧ dtau < dtau_d := by
  have h1 := epem_reheating_strict_temperature_hierarchy C Tgamma Tnu n_gamma n_nu hTnu hTg hng hg hn hT
  have h2 := peebles_inhibition_factor_unit_interval Lam_2s Lam_alpha beta_B C_P h2s halp hbeta hCP
  have hcs_pos : 0 < cs_sq := by nlinarith
  have hcs_lt : 3 * cs_sq < 1 := by
    have hdiff : 1 - 3 * cs_sq = 3 * R_b * cs_sq := by linear_combination -hcs
    have hrhs : 0 < 3 * R_b * cs_sq := by positivity
    linarith
  have hdtau_d_pos : 0 < dtau_d := by nlinarith
  have hlag : dtau < dtau_d := by
    have hdiff : dtau_d - dtau = (1 - R_b) * dtau_d := by linear_combination hdrag
    have hrhs : 0 < (1 - R_b) * dtau_d := mul_pos (by linarith) hdtau_d_pos
    linarith
  exact ⟨⟨h1.1, h1.2.1⟩, h2, ⟨hcs_pos, hcs_lt⟩, hlag⟩

end OrderedRingTheorems

end QOU.StandardModel.CosmologyRelicNeutrinoAndRecombinationBridge
