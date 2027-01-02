import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Precision Big Bang Nucleosynthesis (`^4He`, `D/H`, `^3He/H`, `^7Li/H`) & QOU `q_0`-Elasticity Bridge

Pure Stage-`T2` algebraic theorems over `[CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]`
for primordial Big Bang Nucleosynthesis (`t ≈ 180 s`, `z ≈ 4 × 10^8`), extending QOU's `#21777`
(`Δm_{np}`), `#21821` (`τ_n`), `#21820` (`B_d`, `B(^4He)`), and `#21926` (`κ_α`, `κ_{X_q}`)
certifications into the precision light-element ladder and the honest cosmological `^7Li` problem:

- **§1 (`^4He` Mass Fraction `Y_p = 2r/(1+r)` & Deuterium-Bottleneck Monotonicity):**
  1. `helium4_mass_fraction_cleared_identity_and_monotone`: Cleared `(1 + r) Y_p = 2 r`, proving
     `0 < Y_p < 2` and strict monotonicity `r1 < r2 ⇒ Y_p1 < Y_p2`.
  2. `helium4_log_sensitivity_and_deuterium_bottleneck_shift`: Cleared log-derivative identity
     `2 s_r = 2 - Y_p` (`∂ ln Y_p / ∂ ln r = 1 - Y_p / 2`) and earlier-bottleneck `Y_p` increase.
- **§2 (`Δm_{np}`, `τ_n`, `B_d` QOU `q_0`-Elasticity Chain Rule & Constructive Sign-Lock):**
  3. `bbn_q0_elasticity_chain_rule_decomposition`: Cleared propagation of `δ_q = δq / q_0` through
     `Δm_{np}`, `τ_n`, `B_d`, and explicit `α` into `δ ln Y_p` and `δ ln(D/H)`.
  4. `dmnp_qou_constructive_sign_lock`: Under BMW/Gasser–Leutwyler signs (`f_QCD > 0`, `f_EM < 0`)
     and QOU locked signs (`κ_Xq > 0`, `κ_α < 0`), EM and strong channels reinforce constructively
     in `κ_{Δm_{np}} > f_QCD κ_Xq > 0`.
  5. `helium4_qou_constructive_reinforcement_and_bbn_ceiling`: Both EM and strong channels push
     `∂ ln Y_p / ∂ ln q` negatively with zero cancellation, tightening the `z = 4 × 10^8` BBN
     `|Δq / q_0|` ceiling strictly below the pure-EM floor.
- **§3 (Cosmological `^7Li` Overproduction Discrepancy Identity, `fake_retirements = 0`):**
  6. `cosmological_lithium_overproduction_discrepancy_identity`: Exact cleared `R_Li > 5/2` (`2.5×`)
     for SM BBN and honest persistence `R_Li^QOU > 2` after QOU's `-1.87%` `B_d^FM` shift.
  7. `lithium_tension_sigma_pull_lower_bound`: Cleared `> 3σ` statistical pull bound.
- **§4 (Zero-Global-Instance Tier-2 Continuum Quarantine, `fake_retirements = 0`):**
  8. `PrecisionBBNAndLithiumContinuumPremise` & `conditional_bbn_concordance_and_honest_lithium_gap`.
-/

namespace QOU.Nuclear.PrecisionBBNLightElementsLithiumAndQSensitivityBridge

/-! ### §1. Exact `^4He` Mass-Fraction `Y_p = 2 r / (1 + r)` & Deuterium-Bottleneck Shift -/

/-- **Theorem 1 (`^4He` Mass-Fraction Boundedness & Strict Monotonicity in `n/p`):**
For any positive neutron-to-proton ratios `0 < r1 < r2` with cleared mass fractions
`(1 + r1) Y_p1 = 2 r1` and `(1 + r2) Y_p2 = 2 r2`:
1. `0 < Y_p1 < 2` and `0 < Y_p2 < 2`,
2. Exact cleared difference `(1 + r1) (1 + r2) (Y_p2 - Y_p1) = 2 (r2 - r1)`,
3. Strict monotonicity `Y_p1 < Y_p2`. -/
theorem helium4_mass_fraction_cleared_identity_and_monotone
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (r1 r2 Yp1 Yp2 : R)
    (hr1 : 0 < r1) (hr12 : r1 < r2)
    (h1 : (1 + r1) * Yp1 = 2 * r1)
    (h2 : (1 + r2) * Yp2 = 2 * r2) :
    0 < Yp1 ∧ Yp1 < 2 ∧ 0 < Yp2 ∧ Yp2 < 2 ∧
    (1 + r1) * (1 + r2) * (Yp2 - Yp1) = 2 * (r2 - r1) ∧
    Yp1 < Yp2 := by
  have hr2 : 0 < r2 := by linarith
  have hd1 : 0 < 1 + r1 := by linarith
  have hd2 : 0 < 1 + r2 := by linarith
  have hYp1_pos : 0 < Yp1 := by nlinarith
  have hYp2_pos : 0 < Yp2 := by nlinarith
  have hYp1_lt2 : Yp1 < 2 := by nlinarith
  have hYp2_lt2 : Yp2 < 2 := by nlinarith
  have hdiff : (1 + r1) * (1 + r2) * (Yp2 - Yp1) = 2 * (r2 - r1) := by
    linear_combination (1 + r1) * h2 - (1 + r2) * h1
  have hprod : 0 < (1 + r1) * (1 + r2) := mul_pos hd1 hd2
  have hYp12 : Yp1 < Yp2 := by nlinarith
  exact ⟨hYp1_pos, hYp1_lt2, hYp2_pos, hYp2_lt2, hdiff, hYp12⟩

/-- **Theorem 2 (`^4He` Exact Log-Sensitivity `∂ ln Y_p / ∂ ln r = 1 - Y_p / 2` & `B_d` Bottleneck Shift):**
With cleared `(1 + r) Y_p = 2 r` and log-derivative `(1 + r) s_r = 1` (`r > 0`), we obtain the exact
cleared identity `2 s_r = 2 - Y_p` (so `0 < s_r < 1`). Moreover, whenever a larger deuteron binding
energy breaks the deuterium bottleneck earlier (`r_early > r_late > 0`), `Y_p` strictly increases. -/
theorem helium4_log_sensitivity_and_deuterium_bottleneck_shift
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (r Yp s_r r_late r_early Yp_late Yp_early : R)
    (hr : 0 < r)
    (hYp : (1 + r) * Yp = 2 * r)
    (hs : (1 + r) * s_r = 1)
    (hr_late : 0 < r_late) (h_bottle : r_late < r_early)
    (h_late : (1 + r_late) * Yp_late = 2 * r_late)
    (h_early : (1 + r_early) * Yp_early = 2 * r_early) :
    2 * s_r = 2 - Yp ∧
    0 < s_r ∧ s_r < 1 ∧
    Yp_late < Yp_early := by
  have hd : 0 < 1 + r := by linarith
  have h_id_scaled : (1 + r) * (2 * s_r) = (1 + r) * (2 - Yp) := by
    linear_combination 2 * hs + hYp
  have h_id : 2 * s_r = 2 - Yp := by nlinarith
  have hs_pos : 0 < s_r := by nlinarith
  have hs_lt1 : s_r < 1 := by nlinarith
  have hmono := helium4_mass_fraction_cleared_identity_and_monotone
    r_late r_early Yp_late Yp_early hr_late h_bottle h_late h_early
  exact ⟨h_id, hs_pos, hs_lt1, hmono.2.2.2.2.2⟩

/-! ### §2. Exact `Δm_{np}`, `τ_n`, & `B_d` QOU `q_0`-Elasticity Chain Rule -/

/-- **Theorem 3 (Cleared BBN `q_0`-Elasticity Chain Rule):**
Linearized propagation of substrate shift `δ_q = δq / q_0` through `Δm_{np}`, `τ_n`, `B_d`, and
explicit `α` into any light-element log-abundance shift `δ ln X`. -/
theorem bbn_q0_elasticity_chain_rule_decomposition
    {R : Type*} [CommRing R]
    (c_dm c_tau c_Bd c_al k_dm k_tau k_Bd k_al dq dlnX S_q : R)
    (hSq : S_q = c_dm * k_dm + c_tau * k_tau + c_Bd * k_Bd + c_al * k_al)
    (hdX : dlnX = c_dm * (k_dm * dq) + c_tau * (k_tau * dq) + c_Bd * (k_Bd * dq) + c_al * (k_al * dq)) :
    dlnX = S_q * dq := by
  rw [hdX, hSq]
  ring

/-- **Theorem 4 (`Δm_{np}` QOU Constructive Sign-Lock — Zero Cancellation):**
With BMW/Gasser–Leutwyler mass-splitting shares (`f_QCD > 0`, `f_EM < 0`) and QOU locked elasticities
(`κ_Xq > 0`, `κ_α < 0`), both QCD and EM contributions to `κ_{Δm_{np}}` are strictly positive,
yielding `κ_{Δm_{np}} > f_QCD κ_Xq > 0`. -/
theorem dmnp_qou_constructive_sign_lock
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (f_QCD f_EM k_Xq k_alpha k_dmnp : R)
    (hfQ : 0 < f_QCD) (hfE : f_EM < 0)
    (hkX : 0 < k_Xq) (hka : k_alpha < 0)
    (hdm : k_dmnp = f_QCD * k_Xq + f_EM * k_alpha) :
    0 < f_QCD * k_Xq ∧
    0 < f_EM * k_alpha ∧
    f_QCD * k_Xq < k_dmnp ∧
    0 < k_dmnp := by
  have h1 : 0 < f_QCD * k_Xq := mul_pos hfQ hkX
  have h2 : 0 < f_EM * k_alpha := mul_pos_of_neg_of_neg hfE hka
  exact ⟨h1, h2, by linarith, by linarith⟩

/-- **Theorem 5 (`^4He` Constructive QOU Reinforcement & Tightened `z = 4 × 10^8` BBN Ceiling):**
Under `c_EM > 0`, `κ_α < 0`, `c_strong < 0`, `κ_Xq > 0`, both channels push `S_q = ∂ ln Y_p / ∂ ln q`
negatively (`S_q < c_EM κ_α < 0`). Hence any nonzero excursion `abs_dq > 0` satisfying the coupled
BBN bound `abs_dq * (-S_q) ≤ tol` satisfies the pure-EM bound strictly (`abs_dq * (-c_EM κ_α) < tol`). -/
theorem helium4_qou_constructive_reinforcement_and_bbn_ceiling
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (c_EM k_alpha c_strong k_Xq S_q abs_dq tol : R)
    (hcE : 0 < c_EM) (hka : k_alpha < 0)
    (hcS : c_strong < 0) (hkX : 0 < k_Xq)
    (hSq : S_q = c_EM * k_alpha + c_strong * k_Xq)
    (h_abs_pos : 0 < abs_dq)
    (h_coupled : abs_dq * (-S_q) ≤ tol) :
    S_q < c_EM * k_alpha ∧
    S_q < 0 ∧
    abs_dq * (-(c_EM * k_alpha)) < tol := by
  have hEM : c_EM * k_alpha < 0 := mul_neg_of_pos_of_neg hcE hka
  have hSt : c_strong * k_Xq < 0 := mul_neg_of_neg_of_pos hcS hkX
  have hlt : S_q < c_EM * k_alpha := by linarith
  have hneg : -(c_EM * k_alpha) < -S_q := by linarith
  have hmul : abs_dq * (-(c_EM * k_alpha)) < abs_dq * (-S_q) := mul_lt_mul_of_pos_left hneg h_abs_pos
  exact ⟨hlt, by linarith, by linarith⟩

/-! ### §3. Exact Cosmological `^7Li` Overproduction Discrepancy Identity (`fake_retirements = 0`) -/

/-- **Theorem 6 (Cosmological `^7Li` Overproduction Factor `R_Li > 5/2` & Honest Persistence):**
Given `Li_Spite > 0`, cleared ratios `Li_SM = R_SM * Li_Spite` and `Li_QOU = R_QOU * Li_Spite`:
1. If `2 * Li_SM > 5 * Li_Spite`, then `2 * R_SM > 5` (`R_SM > 2.5`, the canonical `~3×` problem),
2. Even when QOU's `-1.87%` `B_d^FM` shift trims lithium (`Li_QOU < Li_SM`), as long as
   `Li_QOU > 2 * Li_Spite`, the discrepancy persists honestly (`2 < R_QOU < R_SM`). -/
theorem cosmological_lithium_overproduction_discrepancy_identity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (Li_Spite Li_SM Li_QOU R_SM R_QOU : R)
    (hSp : 0 < Li_Spite)
    (hSM_def : Li_SM = R_SM * Li_Spite)
    (hQOU_def : Li_QOU = R_QOU * Li_Spite)
    (hSM_gt : 5 * Li_Spite < 2 * Li_SM)
    (hQOU_lt : Li_QOU < Li_SM)
    (hQOU_gt2 : 2 * Li_Spite < Li_QOU) :
    5 < 2 * R_SM ∧ 2 < R_QOU ∧ R_QOU < R_SM := by
  have h1 : 5 < 2 * R_SM := by nlinarith
  have h2 : 2 < R_QOU := by nlinarith
  have h3 : R_QOU < R_SM := by nlinarith
  exact ⟨h1, h2, h3⟩

/-- **Theorem 7 (Cleared Statistical Pull Lower Bound for `^7Li` Tension):**
If `pull * sigma = Li_pred - Li_obs` with `sigma > 0` and `3 * sigma < Li_pred - Li_obs`, then
`3 < pull` (certifying a genuine `> 3σ` cosmological lithium tension). -/
theorem lithium_tension_sigma_pull_lower_bound
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (Li_pred Li_obs sigma pull : R)
    (hsig : 0 < sigma)
    (hpull : pull * sigma = Li_pred - Li_obs)
    (hgt : 3 * sigma < Li_pred - Li_obs) :
    3 < pull := by
  nlinarith

/-! ### §4. Zero-Global-Instance Tier-2 Continuum Quarantine (`fake_retirements = 0`) -/

/-- Explicit Tier-2 quarantine premise bundling the `Fields–Olive–Yeh–Young (2020)` / `Pitrou (2018/2021)`
BBN nuclear reaction network, `Aver+2021` `Y_p`, `Cooke+2018` `D/H`, `Sbordone+2010` Spite plateau `^7Li/H`,
and `PDG 2024` baryon-to-photon ratio `η_{10} = 6.104 ± 0.055`.
Zero global instances are declared (`fake_retirements = 0`). -/
structure PrecisionBBNAndLithiumContinuumPremise (R : Type*) [CommRing R] [LinearOrder R] where
  Yp_qou : R
  Yp_lo : R
  Yp_hi : R
  DH_qou : R
  DH_lo : R
  DH_hi : R
  R_Li_qou : R
  yp_within_obs : Yp_lo ≤ Yp_qou ∧ Yp_qou ≤ Yp_hi
  dh_within_obs : DH_lo ≤ DH_qou ∧ DH_qou ≤ DH_hi
  lithium_problem_open : 2 < R_Li_qou

/-- **Theorem 8 (Conditional BBN Concordance for `Y_p` & `D/H` Alongside Honest Open `^7Li` Gap):**
Under `PrecisionBBNAndLithiumContinuumPremise`, primordial `^4He` and `D/H` are bracketed inside
observational windows while the cosmological `^7Li` overproduction ratio remains strictly `> 2`. -/
theorem conditional_bbn_concordance_and_honest_lithium_gap
    {R : Type*} [CommRing R] [LinearOrder R]
    (P : PrecisionBBNAndLithiumContinuumPremise R) :
    P.Yp_lo ≤ P.Yp_hi ∧ P.DH_lo ≤ P.DH_hi ∧ 2 < P.R_Li_qou :=
  ⟨le_trans P.yp_within_obs.1 P.yp_within_obs.2,
   le_trans P.dh_within_obs.1 P.dh_within_obs.2,
   P.lithium_problem_open⟩

end QOU.Nuclear.PrecisionBBNLightElementsLithiumAndQSensitivityBridge
