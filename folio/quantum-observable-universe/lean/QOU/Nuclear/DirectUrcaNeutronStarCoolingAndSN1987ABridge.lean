import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Neutron-Star Direct-URCA Cooling Threshold, `Cas A` Minimal Cooling & `SN 1987A` Neutrino Burst Bridge

Pure Stage-`T2` algebraic theorems over `[CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]`
connecting QOU's zero-fit `#21820`/`#21908` neutron-star EOS proton fractions and `#21770` neutrino
mass spectrum to Direct-URCA neutron-star cooling, `Cassiopeia A` minimal cooling & superfluidity,
and `SN 1987A` neutrino burst timing:

- **§1 (LPPH 1991 Direct-URCA Triangle Inequality):**
  1. `direct_urca_pure_npe_one_ninth_threshold`: Exact cleared `9 x_p ≥ 1 ↔ (1 - x_p) ≤ 8 x_p`
     and Fermi-cube identity `(2 p_Fp)^3 - p_Fn^3 = c_k (9 x_p - 1)`.
  2. `direct_urca_muon_ultrarelativistic_cube_bound`: Exact integer-cube certificate proving
     `1476 / 10000 < x_p < 1477 / 10000` (`x_p ≈ 0.147689`, rounded `0.1477`) and `1/9 < x_p`
     for ultra-relativistic `npeμ` matter (`2 t^3 = 1`, `x_p (1 + (1 + t)^3) = 1`).
- **§2 (`T^6` vs `T^8` Cooling-Law Dominance & `Cas A` Slope Theorem):**
  3. `direct_vs_modified_urca_t6_dominates_t8`: Direct-URCA (`T^6`) strictly dominates Modified-URCA
     (`T^8`) at all temperatures `0 < T < T_cross`.
  4. `neutrino_cooling_power_law_exponent_identity`: Cleared cooling exponent `(n - 2) s = -1`
     proving `s_DU = -1/4 < s_PBF = -1/5 < s_MU = -1/6 < 0`.
- **§3 (`SN 1987A` Gravitational Binding, Time-of-Flight Dispersion & Shapiro EP Bound):**
  5. `sn1987a_gravitational_binding_energy_scaling`: Cleared `5 R E_bind = 3 G M^2` compactness law.
  6. `sn1987a_relativistic_tof_dispersion_identity`: Exact cleared `2 E_1^2 E_2^2 c Δt = L m_ν^2 (E_2^2 - E_1^2)`
     with exact `k^2` quadratic suppression (`> 100×` mass margin ⇒ `> 10,000×` delay suppression).
  7. `sn1987a_shapiro_equivalence_principle_bound`: Cleared PPN equivalence-principle bound from
     photon-vs-neutrino arrival synchrony.
- **§4 (Zero-Global-Instance Tier-2 Continuum Quarantine, `fake_retirements = 0`):**
  8. `DirectUrcaCoolingAndSN1987AContinuumPremise` & `conditional_cas_a_minimal_cooling_and_sn1987a_consistency`.
-/

namespace QOU.Nuclear.DirectUrcaNeutronStarCoolingAndSN1987ABridge

/-! ### §1. Exact Lattimer–Pethick–Prakash–Haensel Direct-URCA Triangle Inequality -/

/-- **Theorem 1 (Pure `npe` Direct-URCA Universal `1/9` Threshold):**
With `p_Fp = p_Fe` (charge neutrality `n_p = n_e`) and Fermi-cube scaling `p_Fp^3 = c_k x_p`,
`p_Fn^3 = c_k (1 - x_p)` (`c_k > 0`), the exact ring identity `(2 p_Fp)^3 - p_Fn^3 = c_k (9 x_p - 1)`
implies `(1 - x_p) ≤ 8 x_p ↔ 1 ≤ 9 x_p`, and `p_Fn^3 ≤ (2 p_Fp)^3 ↔ 1 ≤ 9 x_p`. -/
theorem direct_urca_pure_npe_one_ninth_threshold
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (c_k x_p p_Fp p_Fn : R)
    (hck : 0 < c_k)
    (h_p : p_Fp ^ 3 = c_k * x_p)
    (h_n : p_Fn ^ 3 = c_k * (1 - x_p)) :
    (2 * p_Fp) ^ 3 - p_Fn ^ 3 = c_k * (9 * x_p - 1) ∧
    (1 - x_p ≤ 8 * x_p ↔ 1 ≤ 9 * x_p) ∧
    (p_Fn ^ 3 ≤ (2 * p_Fp) ^ 3 ↔ 1 ≤ 9 * x_p) := by
  have hcube : (2 * p_Fp) ^ 3 - p_Fn ^ 3 = c_k * (9 * x_p - 1) := by
    calc
      (2 * p_Fp) ^ 3 - p_Fn ^ 3 = 8 * p_Fp ^ 3 - p_Fn ^ 3 := by ring
      _ = 8 * (c_k * x_p) - c_k * (1 - x_p) := by rw [h_p, h_n]
      _ = c_k * (9 * x_p - 1) := by ring
  refine ⟨hcube, ⟨fun h => by linarith, fun h => by linarith⟩, ?_⟩
  constructor
  · intro hle
    have hnn : 0 ≤ c_k * (9 * x_p - 1) := by linarith
    have h9 : 0 ≤ 9 * x_p - 1 := nonneg_of_mul_nonneg_right hnn hck
    linarith
  · intro h1
    have h9 : 0 ≤ 9 * x_p - 1 := by linarith
    have hnn : 0 ≤ c_k * (9 * x_p - 1) := mul_nonneg (le_of_lt hck) h9
    linarith

/-- **Theorem 2 (Ultra-Relativistic `npeμ` Muon-Included Direct-URCA Threshold `0.1476 < x_p < 0.1477`):**
When ultra-relativistic muons equalize with electrons (`n_e = n_μ = n_p / 2`), `p_Fe = t p_Fp` with
`2 t^3 = 1` (`t = 2^{-1/3} > 0`), and the threshold equation `(1 - x_p) = (1 + t)^3 x_p` (i.e.
`x_p * (1 + (1 + t)^3) = 1`) admits an exact integer-cube certificate:
1. `7937 < 10000 t < 7938` (`t ≈ 0.7937005`),
2. `1476 < 10000 x_p < 1477` (`x_p ≈ 0.1476890`, rounded `0.1477`),
3. Strictly above the pure-`npe` threshold: `1 < 9 x_p` (`x_p > 1/9`). -/
theorem direct_urca_muon_ultrarelativistic_cube_bound
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (t x_p : R)
    (ht_pos : 0 < t)
    (ht_cube : 2 * t ^ 3 = 1)
    (h_thresh : x_p * (1 + (1 + t) ^ 3) = 1) :
    (7937 : R) < 10000 * t ∧
    10000 * t < (7938 : R) ∧
    (1476 : R) < 10000 * x_p ∧
    10000 * x_p < (1477 : R) ∧
    (1 : R) < 9 * x_p := by
  have h10000t_cube : 2 * (10000 * t) ^ 3 = (1000000000000 : R) := by
    calc
      2 * (10000 * t) ^ 3 = 1000000000000 * (2 * t ^ 3) := by ring
      _ = 1000000000000 * 1 := by rw [ht_cube]
      _ = 1000000000000 := by ring
  have h_lo_t : (7937 : R) < 10000 * t := by
    by_contra hle
    have hle' : 10000 * t ≤ (7937 : R) := le_of_not_gt hle
    have hpos : (0 : R) ≤ 10000 * t := by linarith
    have hsq : (10000 * t) ^ 2 ≤ (7937 : R) ^ 2 := by nlinarith
    have hcu : (10000 * t) ^ 3 ≤ (7937 : R) ^ 3 := by nlinarith
    have h2cu : 2 * (10000 * t) ^ 3 ≤ 2 * (7937 : R) ^ 3 := by linarith
    have hnum : (2 : R) * (7937 : R) ^ 3 < (1000000000000 : R) := by norm_num
    linarith
  have h_hi_t : 10000 * t < (7938 : R) := by
    by_contra hge
    have hge' : (7938 : R) ≤ 10000 * t := le_of_not_gt hge
    have hsq : (7938 : R) ^ 2 ≤ (10000 * t) ^ 2 := by nlinarith
    have hcu : (7938 : R) ^ 3 ≤ (10000 * t) ^ 3 := by nlinarith
    have h2cu : 2 * (7938 : R) ^ 3 ≤ 2 * (10000 * t) ^ 3 := by linarith
    have hnum : (1000000000000 : R) < (2 : R) * (7938 : R) ^ 3 := by norm_num
    linarith
  have h2D : 2 * (1 + (1 + t) ^ 3) = 5 + 6 * t + 6 * t ^ 2 := by
    linear_combination ht_cube
  have hD_pos : 0 < 1 + (1 + t) ^ 3 := by
    have hsq : 0 < t ^ 2 := by positivity
    linarith
  have h_t_sq_lo : (7937 : R) ^ 2 < (10000 * t) ^ 2 := by nlinarith
  have h_t_sq_hi : (10000 * t) ^ 2 < (7938 : R) ^ 2 := by nlinarith
  have h2D_scaled :
      2 * (100000000 : R) * (1 + (1 + t) ^ 3) =
        500000000 + 60000 * (10000 * t) + 6 * (10000 * t) ^ 2 := by
    calc
      2 * (100000000 : R) * (1 + (1 + t) ^ 3)
          = 100000000 * (2 * (1 + (1 + t) ^ 3)) := by ring
      _ = 100000000 * (5 + 6 * t + 6 * t ^ 2) := by rw [h2D]
      _ = 500000000 + 60000 * (10000 * t) + 6 * (10000 * t) ^ 2 := by ring
  have h_num_lo : (1354195814 : R) < 2 * (100000000 : R) * (1 + (1 + t) ^ 3) := by
    rw [h2D_scaled]
    have hconst : (1354195814 : R) = 500000000 + 60000 * 7937 + 6 * 7937 ^ 2 := by norm_num
    linarith
  have h_num_hi : 2 * (100000000 : R) * (1 + (1 + t) ^ 3) < (1354351064 : R) := by
    rw [h2D_scaled]
    have hconst : (1354351064 : R) = 500000000 + 60000 * 7938 + 6 * 7938 ^ 2 := by norm_num
    linarith
  have h_prod_id :
      (10000 * x_p) * (2 * (100000000 : R) * (1 + (1 + t) ^ 3)) = (2000000000000 : R) := by
    calc
      (10000 * x_p) * (2 * (100000000 : R) * (1 + (1 + t) ^ 3))
          = 2000000000000 * (x_p * (1 + (1 + t) ^ 3)) := by ring
      _ = 2000000000000 * 1 := by rw [h_thresh]
      _ = 2000000000000 := by ring
  have h_lo_xp : (1476 : R) < 10000 * x_p := by
    have h1476_mul :
        (1476 : R) * (2 * (100000000 : R) * (1 + (1 + t) ^ 3)) < (2000000000000 : R) := by
      have hconst : (1476 : R) * (1354351064 : R) < (2000000000000 : R) := by norm_num
      nlinarith
    nlinarith
  have h_hi_xp : 10000 * x_p < (1477 : R) := by
    have h1477_mul :
        (2000000000000 : R) < (1477 : R) * (2 * (100000000 : R) * (1 + (1 + t) ^ 3)) := by
      have hconst : (2000000000000 : R) < (1477 : R) * (1354195814 : R) := by norm_num
      nlinarith
    nlinarith
  have h_gt_ninth : (1 : R) < 9 * x_p := by linarith
  exact ⟨h_lo_t, h_hi_t, h_lo_xp, h_hi_xp, h_gt_ninth⟩

/-! ### §2. Exact `T^6` vs `T^8` Cooling-Law Dominance & `Cas A` Power-Law Slopes -/

/-- **Theorem 3 (Direct-URCA `T^6` Strictly Dominates Modified-URCA `T^8` Below `T_cross`):**
With `ε_DU = A_DU T^6`, `ε_MU = A_MU T^8`, and crossover scale `A_DU = A_MU T_cross^2`
(`A_MU, T, T_cross > 0`), the emissivity gap factors exactly as
`ε_DU - ε_MU = A_MU T^6 (T_cross - T) (T_cross + T)`, proving `ε_MU < ε_DU` for every `0 < T < T_cross`. -/
theorem direct_vs_modified_urca_t6_dominates_t8
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (A_DU A_MU T T_cross eps_DU eps_MU : R)
    (hA : 0 < A_MU) (hT : 0 < T) (hTlt : T < T_cross)
    (h_cross : A_DU = A_MU * T_cross ^ 2)
    (h_du : eps_DU = A_DU * T ^ 6)
    (h_mu : eps_MU = A_MU * T ^ 8) :
    eps_DU - eps_MU = A_MU * T ^ 6 * (T_cross - T) * (T_cross + T) ∧
    eps_MU < eps_DU := by
  have hfact : eps_DU - eps_MU = A_MU * T ^ 6 * (T_cross - T) * (T_cross + T) := by
    rw [h_du, h_mu, h_cross]
    ring
  have hT6 : 0 < T ^ 6 := by positivity
  have hsub : 0 < T_cross - T := sub_pos.mpr hTlt
  have hadd : 0 < T_cross + T := by linarith
  have hpos : 0 < A_MU * T ^ 6 * (T_cross - T) * (T_cross + T) := by positivity
  exact ⟨hfact, by linarith⟩

/-- **Theorem 4 (Neutrino Cooling Power-Law Exponent Hierarchy `s_DU < s_PBF < s_MU < 0`):**
For linear Fermi-liquid heat capacity `C_v ∝ T` and neutrino luminosity `L_ν ∝ T^n`, the asymptotic
power-law slope `s = d(ln T)/d(ln t)` satisfies cleared `(n - 2) s = -1`, giving exact exponents
`4 s_DU = -1` (`T ∝ t^{-1/4}`), `5 s_PBF = -1` (`T ∝ t^{-1/5}`), `6 s_MU = -1` (`T ∝ t^{-1/6}`),
and strict cooling-speed ordering `s_DU < s_PBF < s_MU < 0`. -/
theorem neutrino_cooling_power_law_exponent_identity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (s_DU s_PBF s_MU : R)
    (hDU : 4 * s_DU = -1)
    (hPBF : 5 * s_PBF = -1)
    (hMU : 6 * s_MU = -1) :
    20 * (s_PBF - s_DU) = 1 ∧
    30 * (s_MU - s_PBF) = 1 ∧
    12 * (s_MU - s_DU) = 1 ∧
    s_DU < s_PBF ∧ s_PBF < s_MU ∧ s_MU < 0 := by
  refine ⟨?_, ?_, ?_, by linarith, by linarith, by linarith⟩
  · linear_combination 4 * hPBF - 5 * hDU
  · linear_combination 5 * hMU - 6 * hPBF
  · linear_combination 2 * hMU - 3 * hDU

/-! ### §3. `SN 1987A` Binding Energy, Neutrino Time-of-Flight Dispersion & Shapiro EP Bound -/

/-- **Theorem 5 (`SN 1987A` Gravitational Binding-Energy Radius Scaling):**
For a neutron star of mass `M > 0`, cleared uniform-sphere binding energy `5 R E_bind = 3 G M^2`
strictly increases as stellar radius shrinks (`0 < R_1 < R_2 ⇒ E_bind_2 < E_bind_1`). -/
theorem sn1987a_gravitational_binding_energy_scaling
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (G M R1 R2 E1 E2 : R)
    (hG : 0 < G) (hM : 0 < M) (hR1 : 0 < R1) (hR12 : R1 < R2)
    (h1 : 5 * R1 * E1 = 3 * G * M ^ 2)
    (h2 : 5 * R2 * E2 = 3 * G * M ^ 2) :
    0 < E1 ∧ 0 < E2 ∧ E2 < E1 := by
  have hM2 : 0 < M ^ 2 := by positivity
  have hRHS : 0 < 3 * G * M ^ 2 := by positivity
  have hR2 : 0 < R2 := by linarith
  have hE1 : 0 < E1 := by nlinarith
  have hE2 : 0 < E2 := by nlinarith
  have hEq : 5 * R1 * E1 = 5 * R2 * E2 := by linarith
  exact ⟨hE1, hE2, by nlinarith⟩

/-- **Theorem 6 (`SN 1987A` Relativistic Neutrino Time-of-Flight Dispersion & Quadratic Mass Scaling):**
From `2 E_1^2 E_2^2 c Δt = L m_ν^2 (E_2^2 - E_1^2)` with `L, c > 0` and `0 < E_1 < E_2`:
1. Any nonzero neutrino mass `m_ν > 0` yields strict dispersion `0 < Δt` (softer neutrino arrives later),
2. Any mass hierarchy `0 ≤ k * m_QOU ≤ m_lim` (`k > 0`) suppresses arrival dispersion quadratically:
   `k^2 * Δt_QOU ≤ Δt_lim` (so a `100×` mass margin yields a `10,000×` delay suppression!). -/
theorem sn1987a_relativistic_tof_dispersion_identity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (L c E1 E2 m_qou m_lim k dt_qou dt_lim : R)
    (hL : 0 < L) (hc : 0 < c) (hE1 : 0 < E1) (hE12 : E1 < E2)
    (hm_pos : 0 < m_qou) (hk_pos : 0 < k) (hm_le : k * m_qou ≤ m_lim)
    (h_qou : 2 * E1 ^ 2 * E2 ^ 2 * c * dt_qou = L * m_qou ^ 2 * (E2 ^ 2 - E1 ^ 2))
    (h_lim : 2 * E1 ^ 2 * E2 ^ 2 * c * dt_lim = L * m_lim ^ 2 * (E2 ^ 2 - E1 ^ 2)) :
    0 < dt_qou ∧ k ^ 2 * dt_qou ≤ dt_lim := by
  have hE2 : 0 < E2 := by linarith
  have hE_diff : 0 < E2 ^ 2 - E1 ^ 2 := by nlinarith
  have hDen : 0 < 2 * E1 ^ 2 * E2 ^ 2 * c := by positivity
  have hm2 : 0 < m_qou ^ 2 := by positivity
  have hRHS : 0 < L * m_qou ^ 2 * (E2 ^ 2 - E1 ^ 2) := by positivity
  have hdt_pos : 0 < dt_qou := by nlinarith
  have hkm_pos : 0 ≤ k * m_qou := by positivity
  have hsq_le : (k * m_qou) ^ 2 ≤ m_lim ^ 2 := by nlinarith
  have h_scaled :
      2 * E1 ^ 2 * E2 ^ 2 * c * (k ^ 2 * dt_qou) =
        L * (k * m_qou) ^ 2 * (E2 ^ 2 - E1 ^ 2) := by
    calc
      2 * E1 ^ 2 * E2 ^ 2 * c * (k ^ 2 * dt_qou)
          = k ^ 2 * (2 * E1 ^ 2 * E2 ^ 2 * c * dt_qou) := by ring
      _ = k ^ 2 * (L * m_qou ^ 2 * (E2 ^ 2 - E1 ^ 2)) := by rw [h_qou]
      _ = L * (k * m_qou) ^ 2 * (E2 ^ 2 - E1 ^ 2) := by ring
  have h_lhs_le :
      2 * E1 ^ 2 * E2 ^ 2 * c * (k ^ 2 * dt_qou) ≤
        2 * E1 ^ 2 * E2 ^ 2 * c * dt_lim := by
    rw [h_scaled, h_lim]
    have hLdiff : 0 ≤ L * (E2 ^ 2 - E1 ^ 2) := by positivity
    nlinarith
  exact ⟨hdt_pos, by nlinarith⟩

/-- **Theorem 7 (`SN 1987A` Shapiro Equivalence-Principle PPN Bound):**
Under cleared Shapiro delay difference `2 Δt_obs = (γ_ν - γ_γ) Δt_GR` with `Δt_GR > 0`, bounding
`|Δt_obs| ≤ Δt_max` bounds `|γ_ν - γ_γ| * Δt_GR ≤ 2 Δt_max` linearly, and exact arrival synchrony
(`Δt_obs = 0`) forces `γ_ν - γ_γ = 0`. -/
theorem sn1987a_shapiro_equivalence_principle_bound
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (dt_obs dt_max dt_GR dgamma : R)
    (hGR : 0 < dt_GR)
    (h_shapiro : 2 * dt_obs = dgamma * dt_GR)
    (h_lo : -dt_max ≤ dt_obs) (h_hi : dt_obs ≤ dt_max) :
    -(2 * dt_max) ≤ dgamma * dt_GR ∧ dgamma * dt_GR ≤ 2 * dt_max ∧
    (dt_obs = 0 → dgamma = 0) := by
  refine ⟨by linarith, by linarith, ?_⟩
  intro h0
  have hmul : dgamma * dt_GR = 0 := by linarith
  rcases mul_eq_zero.mp hmul with hd | hgr0
  · exact hd
  · linarith

/-! ### §4. Zero-Global-Instance Tier-2 Continuum Quarantine (`fake_retirements = 0`) -/

/-- Explicit Tier-2 quarantine premise bundling empirical Yakovlev–Pethick neutrino emissivities,
`Cas A` Chandra X-ray thermal evolution (`Heinke & Ho 2010` / `Posselt & Pavlov 2022`), and
`SN 1987A` Kamiokande-II / IMB / Baksan burst observations (`L = 51.4 kpc`).
Zero global instances are declared (`fake_retirements = 0`). -/
structure DirectUrcaCoolingAndSN1987AContinuumPremise (R : Type*) [CommRing R] [LinearOrder R] where
  x_p_1p4 : R
  x_p_2p0 : R
  x_p_dUrca_mu : R
  dt_qou_sn1987a : R
  dt_burst_obs : R
  cas_a_minimal_1p4_blocked : x_p_1p4 < x_p_dUrca_mu
  heavy_2p0_urca_open : x_p_dUrca_mu ≤ x_p_2p0
  sn1987a_sub_burst_synchrony : 0 < dt_qou_sn1987a ∧ dt_qou_sn1987a < dt_burst_obs

/-- **Theorem 8 (Conditional `Cas A` Minimal Cooling & `SN 1987A` Burst Synchrony):**
Under `DirectUrcaCoolingAndSN1987AContinuumPremise`, canonical `1.4 M_⊙` stars strictly separate
from heavy `2.0 M_⊙` stars across the Direct-URCA threshold (`x_p_1p4 < x_p_2p0`) while `SN 1987A`
arrival dispersion stays strictly inside the observed burst window. -/
theorem conditional_cas_a_minimal_cooling_and_sn1987a_consistency
    {R : Type*} [CommRing R] [LinearOrder R]
    (P : DirectUrcaCoolingAndSN1987AContinuumPremise R) :
    P.x_p_1p4 < P.x_p_2p0 ∧ P.dt_qou_sn1987a < P.dt_burst_obs :=
  ⟨lt_of_lt_of_le P.cas_a_minimal_1p4_blocked P.heavy_2p0_urca_open, P.sn1987a_sub_burst_synchrony.2⟩

end QOU.Nuclear.DirectUrcaNeutronStarCoolingAndSN1987ABridge
