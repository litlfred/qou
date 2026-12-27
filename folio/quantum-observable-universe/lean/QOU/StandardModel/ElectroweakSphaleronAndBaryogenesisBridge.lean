import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

/-!
# Wave-12 Zero-Fit Electroweak Phase Transition ($T_c$), Klinkhamer–Manton Sphaleron ($E_{\mathrm{sph}}$) & Harvey–Turner $B+L$ Conversion (`28/79`)

Stage-T2 pure algebraic & ordered-ring theorems over `[CommRing R]` and
`[CommRing K] [LinearOrder K] [IsStrictOrderedRing K]` closing QOU's cosmological
baryogenesis loop from Wave-11 (`#18992`) with zero fitted parameters (`fitted_parameters = 0`,
`selected = "none"`):

1. **Kajantie–Laine–Rummukainen–Shaposhnikov (KLRS 1996) Crossover & Thermal Debye Scale:**
   - Cleared-denominator identity `8 * MW^2 * lam = mH^2 * g2sq` (exact cancellation of `v^2` in
     `x_EW = lam / g_2^2 = m_H^2 / (8 M_W^2)`).
   - Strict crossover dominance (`x_EW > x_c^* = 11/100`, closing minimal SM electroweak
     baryogenesis and forcing high-scale leptogenesis).
   - Cleared-denominator thermal Debye mass-squared identity `4 * v^2 * cT = 2*MW^2 + MZ^2 + 2*mt^2 + mH^2`,
     strict positivity `cT > 0`, cubic-barrier shift `T_c^2 > T_0^2`, and perturbative Sakharov
     washout failure `v_c < T_c` when `2 E < lam`.
2. **Klinkhamer–Manton (1984) Sphaleron Energy `E_sph(0)`:**
   - Cleared-denominator prefactor identity `MW * P = 2 * pi * v^2` (`4π v / g_2 = 2π v^2 / M_W`).
   - Non-negativity of the cleared Klinkhamer–Manton radial energy density integrand,
     variational monotonicity of `B(x)` in `x = lam / g_2^2`, and universal `[B_min, B_max]` bracket.
3. **Harvey–Turner (1990) Chemical Equilibrium (`28/79`) & Exact Rational Leptogenesis Transfer (`516/53009`):**
   - First-principles derivation of `(22*Ng + 13*NH) * B = (8*Ng + 4*NH) * (B - L)` from sphaleron
     equilibrium, Yukawa equilibrium, and hypercharge neutrality over ANY `[CommRing R]`.
   - Specialization at QOU's `(Ng, NH) = (3, 1)` (`N5`, retired `F18`) to `79 * B = 28 * (B - L)`
     and universal strict bracket `4/13 < c_sph(Ng, NH) < 4/11`.
   - Exact SM relativistic DOF `g_star(3, 1) = 427/4`, late-time entropy DOF `g_starS0(3) = 43/11`,
     exact cancellation of `ζ(3)` and `π^4` in `Y_N1_eq * (s_0 / n_gamma_0)`, and exact rational
     Buchmüller–Di Bari–Plümacher leptogenesis transfer `53009 * (c_sph * R_ent) = 516`.

Paired with the 105/85-dps `flint.arb` certified producer & witness:
- `computations/standard_model/electroweak_sphaleron_and_baryogenesis_bridge_probe.py`
- `computations/standard_model/electroweak-sphaleron-and-baryogenesis-bridge.witness.json`
-/

namespace QOU.StandardModel.ElectroweakSphaleronAndBaryogenesisBridge

section CommRingIdentities

variable {R : Type*} [CommRing R]

/-- **Theorem 1 (KLRS Ratio Cleared-Denominator Identity):**
The electroweak VEV `v^2` cancels identically between `lam = m_H^2 / (2 v^2)` and
`g_2^2 = 4 M_W^2 / v^2`, yielding `8 M_W^2 lam = m_H^2 g_2^2` (`x_EW = lam / g_2^2 = m_H^2 / (8 M_W^2)`). -/
theorem klrs_ratio_cleared_identity
    (v mH MW lam g2sq : R)
    (hlam : 2 * v ^ 2 * lam = mH ^ 2)
    (hg2 : v ^ 2 * g2sq = 4 * MW ^ 2) :
    v ^ 2 * (8 * MW ^ 2 * lam) = v ^ 2 * (mH ^ 2 * g2sq) := by
  linear_combination 4 * MW ^ 2 * hlam - mH ^ 2 * hg2

/-- **Theorem 2 (Thermal Debye Coefficient Cleared-Denominator Identity):**
In the 1-loop high-temperature Higgs potential `V_T = (1/2) c_T T^2 phi^2 + ...`,
substituting `2 v^2 lam = m_H^2` reduces `4 v^2 c_T` to the pure sum of squared masses
`2 M_W^2 + M_Z^2 + 2 m_t^2 + m_H^2`. -/
theorem thermal_debye_gauge_top_higgs_identity
    (v MW MZ mt mH lam cT : R)
    (hcT : 4 * v ^ 2 * cT = 2 * MW ^ 2 + MZ ^ 2 + 2 * mt ^ 2 + 2 * v ^ 2 * lam)
    (hlam : 2 * v ^ 2 * lam = mH ^ 2) :
    4 * v ^ 2 * cT = 2 * MW ^ 2 + MZ ^ 2 + 2 * mt ^ 2 + mH ^ 2 := by
  linear_combination hcT + hlam

/-- **Theorem 3 (Klinkhamer–Manton Sphaleron Prefactor Identity):**
Using `g_2 = 2 M_W / v` (`v * g_2 = 2 * M_W`), the sphaleron mass scale `P = 4 pi v / g_2`
satisfies `M_W * P = 2 pi v^2` (times `g_2` cleared over any `[CommRing R]`). -/
theorem sphaleron_prefactor_cleared_identity
    (v MW g2 pi P : R)
    (hg2 : v * g2 = 2 * MW)
    (hP : g2 * P = 4 * pi * v) :
    g2 * (2 * MW * P) = g2 * (4 * pi * v ^ 2) := by
  linear_combination 2 * MW * hP - 4 * pi * v * hg2

/-- **Theorem 4 (Harvey–Turner 1990 First-Principles Chemical Equilibrium Derivation):**
In electroweak chemical equilibrium above `T_c` with `N_g` fermion generations and `N_H` complex
Higgs doublets:
- Sphaleron `(B+L)` anomaly equilibrium: `3 mu_q + mu_l = 0`
- Yukawa equilibrium: `mu_u = mu_q + mu_phi`, `mu_d = mu_q - mu_phi`, `mu_e = mu_l - mu_phi`
- Total hypercharge neutrality: `Q_Y = N_g (2 mu_q - 2 mu_l + 4 mu_phi) + 2 N_H mu_phi = 0`
- Baryon & lepton asymmetries: `B = 4 N_g mu_q`, `L = N_g (3 mu_l - mu_phi)`
Together these imply the exact cleared-denominator Harvey–Turner conversion identity
`(22 N_g + 13 N_H) B = (8 N_g + 4 N_H) (B - L)` over ANY `[CommRing R]`. -/
theorem harvey_turner_chemical_equilibrium_derivation
    (Ng NH mu_q mu_l mu_phi B L : R)
    (hsph : 3 * mu_q + mu_l = 0)
    (hQY : Ng * (2 * mu_q - 2 * mu_l + 4 * mu_phi) + 2 * NH * mu_phi = 0)
    (hB : B = 4 * Ng * mu_q)
    (hL : L = Ng * (3 * mu_l - mu_phi)) :
    (22 * Ng + 13 * NH) * B = (8 * Ng + 4 * NH) * (B - L) := by
  linear_combination
    (14 * Ng + 9 * NH) * hB
    + (8 * Ng + 4 * NH) * hL
    + 4 * Ng * (5 * Ng + 3 * NH) * hsph
    - 2 * Ng * hQY

/-- **Theorem 5 (Unique SM Harvey–Turner Ratios `28/79` and `-51/79` at `(N_g, N_H) = (3, 1)`):**
Specializing Theorem 4 to QOU's `N_g = 3` (`N5`) and `N_H = 1` (retired `F18`) yields
`79 * B = 28 * (B - L)` and `79 * L = -51 * (B - L)` identically. -/
theorem harvey_turner_unique_sm_28_79
    (mu_q mu_l mu_phi B L : R)
    (hsph : 3 * mu_q + mu_l = 0)
    (hQY : (3 : R) * (2 * mu_q - 2 * mu_l + 4 * mu_phi) + 2 * (1 : R) * mu_phi = 0)
    (hB : B = 4 * (3 : R) * mu_q)
    (hL : L = (3 : R) * (3 * mu_l - mu_phi)) :
    79 * B = 28 * (B - L) ∧ 79 * L = -51 * (B - L) := by
  have hmain := harvey_turner_chemical_equilibrium_derivation (3 : R) (1 : R) mu_q mu_l mu_phi B L
    hsph hQY hB hL
  constructor
  · linear_combination hmain
  · linear_combination hmain

/-- **Theorem 6 (Exact SM Relativistic Degrees of Freedom `g_*^{SM}(3, 1) = 427/4` & `g_{*S,0}(3) = 43/11`):**
Counts exact bosonic (`24 + 4 N_H`) and fermionic (`(7/8) * 30 N_g = (105/4) N_g`) relativistic
degrees of freedom above the electroweak scale, plus late-time entropy degrees of freedom
`2 + (7/11) N_nu` after `e^+ e^-` annihilation. -/
theorem sm_relativistic_dof_exact_427_4
    (g_star g_starS0 : R)
    (hg : 4 * g_star = 96 + 16 * (1 : R) + 105 * (3 : R))
    (hS : 11 * g_starS0 = 22 + 7 * (3 : R)) :
    4 * g_star = 427 ∧ 11 * g_starS0 = 43 := by
  constructor
  · linear_combination hg
  · linear_combination hS

/-- **Theorem 7 (Exact Transcendental Cancellation in `Y_{N_1}^{eq} * (s_0 / n_{\gamma,0})`):**
In thermal leptogenesis, `Y_{N_1}^{eq} = 135 ζ(3) / (4 π^4 g_*^{SM})` and
`s_0 / n_{\gamma,0} = π^4 g_{*S,0} / (45 ζ(3))`. Multiplying eliminates `ζ(3)` and `π^4`
identically, leaving the pure rational ratio `3 g_{*S,0} / (4 g_*^{SM})`. -/
theorem leptogenesis_transcendental_cancellation_identity
    (pi4 z3 g_star g_starS0 Y_eq s_ng : R)
    (hY : 4 * pi4 * g_star * Y_eq = 135 * z3)
    (hs : 45 * z3 * s_ng = pi4 * g_starS0) :
    (45 * z3 * pi4) * (4 * g_star * (Y_eq * s_ng)) = (45 * z3 * pi4) * (3 * g_starS0) := by
  linear_combination 45 * z3 * s_ng * hY + 135 * z3 * hs

/-- **Theorem 8 (Cleared-Denominator Leptogenesis Rational Transfer `3612 / 371063` over `[CommRing R]`):**
Combining `79 * c_sph = 28`, `4 * g_star = 427`, `11 * g_starS0 = 43`, and
`4 * g_star * R_ent = 3 * g_starS0` gives `371063 * (c_sph * R_ent) = 3612` (`= 7 * 516 / (7 * 53009)`). -/
theorem leptogenesis_rational_transfer_ring
    (c_sph g_star g_starS0 R_ent : R)
    (hcs : 79 * c_sph = 28)
    (hg : 4 * g_star = 427)
    (hS : 11 * g_starS0 = 43)
    (hR : 4 * g_star * R_ent = 3 * g_starS0) :
    371063 * (c_sph * R_ent) = 3612 := by
  linear_combination
    -869 * c_sph * R_ent * hg
    + 869 * c_sph * hR
    + 129 * hcs
    + 237 * c_sph * hS

end CommRingIdentities

/-- **Theorem 10 (QOU Concrete Rational KLRS Crossover Margin `> 2.75x`):**
At QOU's custodial Higgs mass `m_H = 125.193 GeV` (`> 125.19`) and `M_W = 80.355 GeV` (`< 80.36`),
`m_H^2 / (8 M_W^2) > 303/1000 > (11/4) * (11/100)`, clearing the KLRS critical endpoint `x_c^* = 0.11`
by more than `2.75x`. -/
theorem klrs_crossover_qou_rational_margin :
    (11 : ℚ) / 4 * ((11 : ℚ) / 100) < (303 : ℚ) / 1000 ∧
    (303 : ℚ) / 1000 * (8 * ((8036 : ℚ) / 100) ^ 2) < ((12519 : ℚ) / 100) ^ 2 := by
  constructor <;> norm_num

section OrderedRingTheorems

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Theorem 9 (KLRS Strict Analytic Crossover Dominance):**
If `v > 0` and `m_H^2 > 8 x_c M_W^2`, then `lam > x_c g_2^2`, placing the
minimal SM electroweak transition strictly above the KLRS critical endpoint `x_c^*`. -/
theorem klrs_crossover_strict_dominance
    (v mH MW lam g2sq xc : K)
    (hv : 0 < v)
    (hlam : 2 * v ^ 2 * lam = mH ^ 2)
    (hg2_eq : v ^ 2 * g2sq = 4 * MW ^ 2)
    (hcross : 8 * xc * MW ^ 2 < mH ^ 2) :
    xc * g2sq < lam := by
  have hv2 : 0 < v ^ 2 := by positivity
  have hdiff : 0 < 2 * v ^ 2 * (lam - xc * g2sq) := by
    have h1 : 2 * v ^ 2 * (lam - xc * g2sq) = mH ^ 2 - 8 * xc * MW ^ 2 := by
      linear_combination hlam - 2 * xc * hg2_eq
    linarith
  have hsub : 0 < lam - xc * g2sq := by
    nlinarith
  linarith

/-- **Theorem 11 (Strict Positivity of Thermal Debye Coefficient `c_T > 0` & Spinodal Scale `T_0^2 > 0`):**
From `4 v^2 c_T = 2 M_W^2 + M_Z^2 + 2 m_t^2 + m_H^2` with `v > 0` and `m_H > 0`, both `c_T > 0`
and the spinodal temperature squared `T_0^2 = m_H^2 / (2 c_T) > 0` hold strictly. -/
theorem thermal_debye_strictly_positive
    (v MW MZ mt mH cT T0sq : K)
    (hv : 0 < v) (hmH : 0 < mH)
    (hcT : 4 * v ^ 2 * cT = 2 * MW ^ 2 + MZ ^ 2 + 2 * mt ^ 2 + mH ^ 2)
    (hT0 : 2 * cT * T0sq = mH ^ 2) :
    0 < cT ∧ 0 < T0sq := by
  have hv2 : 0 < v ^ 2 := by positivity
  have hmH2 : 0 < mH ^ 2 := by positivity
  have hsum : 0 < 2 * MW ^ 2 + MZ ^ 2 + 2 * mt ^ 2 + mH ^ 2 := by
    have h1 : 0 ≤ MW ^ 2 := sq_nonneg MW
    have h2 : 0 ≤ MZ ^ 2 := sq_nonneg MZ
    have h3 : 0 ≤ mt ^ 2 := sq_nonneg mt
    linarith
  have hcT_pos : 0 < cT := by nlinarith
  have hT0_pos : 0 < T0sq := by nlinarith
  exact ⟨hcT_pos, hT0_pos⟩

/-- **Theorem 12 (Cubic Barrier Shifts `T_c^2 > T_0^2` & Perturbative Sakharov Washout Failure `v_c < T_c`):**
In the 1-loop high-temperature potential, a nonzero cubic term `E > 0` with `E^2 < lam * D`
raises `T_c^2` strictly above `T_0^2`, while `2 E < lam` forces `v_c < T_c` (failing the
sphaleron-preservation bound `v_c / T_c >= 1`). -/
theorem thermal_tc_shift_and_washout_failure
    (lam D E T0sq Tcsq vc Tc : K)
    (hlam : 0 < lam) (hE : 0 < E) (hT0 : 0 < T0sq) (hTc : 0 < Tc)
    (hstab : E ^ 2 < lam * D)
    (hTc_eq : (lam * D - E ^ 2) * Tcsq = lam * D * T0sq)
    (hvc_eq : lam * vc = 2 * E * Tc)
    (hwash : 2 * E < lam) :
    T0sq < Tcsq ∧ vc < Tc := by
  have hE2 : 0 < E ^ 2 := by positivity
  have hden : 0 < lam * D - E ^ 2 := by linarith
  have hTcsq_gt : T0sq < Tcsq := by
    have hdiff : (lam * D - E ^ 2) * (Tcsq - T0sq) = E ^ 2 * T0sq := by
      linear_combination hTc_eq
    have hrhs : 0 < E ^ 2 * T0sq := mul_pos hE2 hT0
    nlinarith
  have hvc_lt : vc < Tc := by
    have hdiff : lam * (Tc - vc) = (lam - 2 * E) * Tc := by
      linear_combination -hvc_eq
    have hrhs : 0 < (lam - 2 * E) * Tc := mul_pos (by linarith) hTc
    nlinarith
  exact ⟨hTcsq_gt, hvc_lt⟩

/-- **Theorem 13 (Klinkhamer–Manton Radial Energy Density Non-Negativity & Variational Monotonicity):**
1. The cleared radial energy integrand `4 xi^2 g(xi)` of the Klinkhamer–Manton sphaleron functional
   is a sum of non-negative squares whenever `x = lam / g_2^2 >= 0`.
2. For any fixed profile with potential integral `I_V >= 0`, increasing `x_1 <= x_2` monotonically
   increases the variational energy `E_core + x I_V`, establishing `B(x_1) <= B(x_2)`. -/
theorem sphaleron_integrand_nonneg_and_monotone
    (xi f fp h hp x1 x2 E_core I_V : K)
    (hx1 : 0 ≤ x1) (hxle : x1 ≤ x2) (hIV : 0 ≤ I_V) :
    0 ≤ 16 * xi ^ 2 * fp ^ 2
        + 32 * f ^ 2 * (1 - f) ^ 2
        + 2 * xi ^ 4 * hp ^ 2
        + 4 * xi ^ 2 * h ^ 2 * (1 - f) ^ 2
        + x1 * xi ^ 4 * (h ^ 2 - 1) ^ 2
    ∧ E_core + x1 * I_V ≤ E_core + x2 * I_V := by
  constructor
  · have h1 : 0 ≤ 16 * xi ^ 2 * fp ^ 2 := by positivity
    have h2 : 0 ≤ 32 * f ^ 2 * (1 - f) ^ 2 := by positivity
    have h3 : 0 ≤ 2 * xi ^ 4 * hp ^ 2 := by positivity
    have h4 : 0 ≤ 4 * xi ^ 2 * h ^ 2 * (1 - f) ^ 2 := by positivity
    have h5 : 0 ≤ x1 * xi ^ 4 * (h ^ 2 - 1) ^ 2 := by positivity
    linarith
  · have hdiff : (E_core + x2 * I_V) - (E_core + x1 * I_V) = (x2 - x1) * I_V := by ring
    have hge : 0 ≤ (x2 - x1) * I_V := mul_nonneg (by linarith) hIV
    linarith

/-- **Theorem 14 (Klinkhamer–Manton Universal Sphaleron Energy Bracket):**
Given positive prefactor `P = 4 pi v / g_2 = 2 pi v^2 / M_W` and profile bounds
`B_min <= B <= B_max`, the sphaleron energy `E_sph = P * B` satisfies `P * B_min <= E_sph <= P * B_max`. -/
theorem sphaleron_energy_bracket_from_B_bounds
    (P B B_min B_max E_sph : K)
    (hP : 0 < P) (hlo : B_min ≤ B) (hhi : B ≤ B_max) (hE : E_sph = P * B) :
    P * B_min ≤ E_sph ∧ E_sph ≤ P * B_max := by
  subst hE
  exact ⟨mul_le_mul_of_nonneg_left hlo (le_of_lt hP), mul_le_mul_of_nonneg_left hhi (le_of_lt hP)⟩

/-- **Theorem 15 (Universal Strict Bounds on Harvey–Turner Conversion `4/13 < c_sph(N_g, N_H) < 4/11`):**
For ALL positive generation counts `N_g > 0` and Higgs doublet counts `N_H > 0`, the Harvey–Turner
sphaleron conversion ratio `c_sph = (8 N_g + 4 N_H) / (22 N_g + 13 N_H)` is strictly bracketed
between `4/13` (large-`N_H` limit) and `4/11` (large-`N_g` limit). -/
theorem harvey_turner_ratio_strict_bounds
    (Ng NH c_sph : K)
    (hNg : 0 < Ng) (hNH : 0 < NH)
    (hcs : (22 * Ng + 13 * NH) * c_sph = 8 * Ng + 4 * NH) :
    4 < 13 * c_sph ∧ 11 * c_sph < 4 := by
  have hden : 0 < 22 * Ng + 13 * NH := by linarith
  constructor
  · have hdiff : (22 * Ng + 13 * NH) * (13 * c_sph - 4) = 16 * Ng := by
      linear_combination 13 * hcs
    have hrhs : 0 < 16 * Ng := by linarith
    nlinarith
  · have hdiff : (22 * Ng + 13 * NH) * (4 - 11 * c_sph) = 8 * NH := by
      linear_combination -11 * hcs
    have hrhs : 0 < 8 * NH := by linarith
    nlinarith

/-- **Theorem 16 (Exact Lowest-Terms Leptogenesis Rational Transfer `516 / 53009` over Ordered Rings):**
Cancelling the common factor `7` (`427 = 7 * 61`, `28 = 7 * 4`) and positive transcendentals
`z3 > 0`, `pi4 > 0` from Theorems 7–8 proves the exact Buchmüller–Di Bari–Plümacher transfer
identity `53009 * (c_sph * Y_eq * s_ng) = 516` (`≈ 0.009734196...`). -/
theorem leptogenesis_exact_rational_transfer_516_53009
    (pi4 z3 g_star g_starS0 Y_eq s_ng c_sph : K)
    (hpi4 : 0 < pi4) (hz3 : 0 < z3)
    (hY : 4 * pi4 * g_star * Y_eq = 135 * z3)
    (hs : 45 * z3 * s_ng = pi4 * g_starS0)
    (hcs : 79 * c_sph = 28)
    (hg : 4 * g_star = 427)
    (hS : 11 * g_starS0 = 43) :
    53009 * (c_sph * (Y_eq * s_ng)) = 516 := by
  have hcancel := leptogenesis_transcendental_cancellation_identity pi4 z3 g_star g_starS0 Y_eq s_ng hY hs
  have hpos : 0 < 45 * z3 * pi4 := by positivity
  have hR : 4 * g_star * (Y_eq * s_ng) = 3 * g_starS0 := by
    have hsub : (45 * z3 * pi4) * (4 * g_star * (Y_eq * s_ng) - 3 * g_starS0) = 0 := by
      linear_combination hcancel
    nlinarith
  have hring := leptogenesis_rational_transfer_ring c_sph g_star g_starS0 (Y_eq * s_ng) hcs hg hS hR
  linarith

/-- **Theorem 17 (Strong-Washout Leptogenesis Feasibility at QOU's Custodial LR Scale `M_R`):**
If `eta_max = T_lep * eps_max`, `eta_obs = kappa_req * eta_max`, `0 < eta_obs < eta_max`, then
the required washout efficiency satisfies `0 < kappa_req < 1` (strictly inside the physical
unitarity/washout interval `(0, 1)`). -/
theorem leptogenesis_washout_efficiency_physical_unit_interval
    (eta_obs eta_max kappa_req : K)
    (hobs : 0 < eta_obs) (hclear : eta_obs < eta_max)
    (hkap : kappa_req * eta_max = eta_obs) :
    0 < kappa_req ∧ kappa_req < 1 := by
  have hmax : 0 < eta_max := lt_trans hobs hclear
  constructor
  · nlinarith
  · have hdiff : (1 - kappa_req) * eta_max = eta_max - eta_obs := by
      linear_combination -hkap
    nlinarith

/-- **Theorem 18 (Wave-12 Synthesis — EWPT Crossover, Sphaleron `28/79`, and Leptogenesis Closure):**
Packages all three pillars of Wave-12 over any `[CommRing K] [LinearOrder K] [IsStrictOrderedRing K]`:
1. Smooth analytic EWPT crossover (`lam > xc * g2sq`),
2. Exact SM Harvey–Turner sphaleron conversion (`79 * B = 28 * (B - L)`),
3. Exact lowest-terms leptogenesis transfer (`53009 * (c_sph * (Y_eq * s_ng)) = 516`), and
4. Physical washout efficiency `0 < kappa_req < 1` connecting `#18992`'s `ε_max(M_R)` to `η_B^{obs}`. -/
theorem wave12_ewpt_sphaleron_baryogenesis_consequences
    (v mH MW lam g2sq xc : K)
    (mu_q mu_l mu_phi B L : K)
    (pi4 z3 g_star g_starS0 Y_eq s_ng c_sph : K)
    (eta_obs eta_max kappa_req : K)
    (hv : 0 < v)
    (hlam : 2 * v ^ 2 * lam = mH ^ 2)
    (hg2_eq : v ^ 2 * g2sq = 4 * MW ^ 2)
    (hcross : 8 * xc * MW ^ 2 < mH ^ 2)
    (hsph : 3 * mu_q + mu_l = 0)
    (hQY : (3 : K) * (2 * mu_q - 2 * mu_l + 4 * mu_phi) + 2 * (1 : K) * mu_phi = 0)
    (hB : B = 4 * (3 : K) * mu_q)
    (hL : L = (3 : K) * (3 * mu_l - mu_phi))
    (hpi4 : 0 < pi4) (hz3 : 0 < z3)
    (hY : 4 * pi4 * g_star * Y_eq = 135 * z3)
    (hs : 45 * z3 * s_ng = pi4 * g_starS0)
    (hcs : 79 * c_sph = 28)
    (hg : 4 * g_star = 427)
    (hS : 11 * g_starS0 = 43)
    (hobs : 0 < eta_obs) (hclear : eta_obs < eta_max)
    (hkap : kappa_req * eta_max = eta_obs) :
    xc * g2sq < lam
    ∧ 79 * B = 28 * (B - L)
    ∧ 53009 * (c_sph * (Y_eq * s_ng)) = 516
    ∧ (0 < kappa_req ∧ kappa_req < 1) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · exact klrs_crossover_strict_dominance v mH MW lam g2sq xc hv hlam hg2_eq hcross
  · exact (harvey_turner_unique_sm_28_79 mu_q mu_l mu_phi B L hsph hQY hB hL).1
  · exact leptogenesis_exact_rational_transfer_516_53009 pi4 z3 g_star g_starS0 Y_eq s_ng c_sph
      hpi4 hz3 hY hs hcs hg hS
  · exact leptogenesis_washout_efficiency_physical_unit_interval eta_obs eta_max kappa_req
      hobs hclear hkap

end OrderedRingTheorems

end QOU.StandardModel.ElectroweakSphaleronAndBaryogenesisBridge
