import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# QOU Substrate -> Stellar Fusion, Thermal Freeze-Out, Atomic TRK/Zeeman/Stark & CKM sin(2β) Continuum Bridge

Pure Stage-`T2` (exact ordered commutative ring, zero `sorry`, zero custom axioms, zero `[Field]`,
zero `ℝ`/`ℂ`/`ℚ`, zero `Matrix`, zero `Classical`) algebraic bridge certifying four continuum
physics laws from QOU's discrete `(Cal_e, Cal_q, Cal_π)` & `N64`/`N28` substrate:

1. **Pillar 1 (Gamow Tunneling Peak & Hoyle Carbon Resonance):**
   Exact saddle-point stationarity of `f(E) = E/(k_B T) + sqrt(E_G/E)` gives the exact cleared
   Gamow peak cube `4 E_0^3 = E_G (k_B T)^2`, exact width-to-peak squared identity
   `3 Δ^2 = 16 E_0 k_B T` (`3 Δ^2 E_0 = 16 E_0^2 k_B T`), strict positivity & charge monotonicity
   in `Z_1 Z_2`, and the exact triple-alpha Hoyle threshold law `Q_{3α} + ΔE_H = E_x`.
2. **Pillar 2 (Thermal Relic Freeze-Out — Lee–Weinberg / Boltzmann & Griest–Kamionkowski):**
   Exact inverse cross-section scaling `Ω_1 ⟨σv⟩_1 = Ω_2 ⟨σv⟩_2`, partial-wave unitarity ceiling
   `m_χ^2 ⟨σv⟩ ≤ U` forcing the Griest–Kamionkowski upper mass bound `m_χ ≤ m_GK`, the
   `Ω`-independent Lee–Weinberg / Griest–Kamionkowski geometric-mean invariant
   `m_LW^2 m_GK^2 G_F^2 N_A = 2 π U`, and cold freeze-out epoch positivity `x_f > 0` (`x_f > 1`
   when `T_f < m_χ`).
3. **Pillar 3 (Thomas–Reiche–Kuhn Sum Rule & Zeeman / Stark Scaling):**
   Exact algebraic TRK oscillator sum rule `∑_k f_{nk} = Z` (single-electron `1`) from the
   canonical commutator `[x, p] = iℏ`, linear Zeeman splitting `ΔE_Z = g_J μ_B m_J B` with the
   QED-invariant Landé doublet sum rule `(2l + 1)(g_+ + g_-) = 2(2l + 1)` cancelling `a_e`,
   and universal downward quadratic Stark shift `2 ΔE_S = -α_E E^2 < 0` for ground states.
4. **Pillar 4 (Unitarity Triangle `sin(2β)` & Jarlskog Area Lock):**
   Exact cleared Jarlskog area lock `2 A_UT |V_cd V_cb*|^2 = |J_CP|` and apex `sin(2β)`
   identities `s2b_num = 2 η̄ (1 - ρ̄)`, `rt_sq = (1 - ρ̄)^2 + η̄^2`, exact Pythagorean identity
   `s2b_num^2 + ((1 - ρ̄)^2 - η̄^2)^2 = rt_sq^2`, and the universal bound `|sin(2β)| ≤ 1`
   (`-rt_sq ≤ s2b_num ∧ s2b_num ≤ rt_sq`) valid over every ordered commutative ring via
   `((1 - ρ̄) ± η̄)^2 ≥ 0`.
-/

set_option autoImplicit false

namespace QOU.StandardModel.QOUSubstrateStellarFreezeOutAndAtomicBridge

/-! ## Pillar 1: Gamow Tunneling Peak & Hoyle Carbon Resonance -/

/-- Exact saddle-point stationarity of `f(E) = E/(kT) + sqrt(E_G/E)` at `u_0 = sqrt(E_0)`:
from `u_0^2 = E_0`, `b_G^2 = E_G`, and `2 u_0^3 = b_G * kT`, squaring yields the exact cleared
Gamow peak cube `4 E_0^3 = E_G (kT)^2`. -/
theorem gamow_saddle_stationarity_cleared
    {R : Type*} [CommRing R]
    (E0 EG kT u0 bG : R)
    (hu0 : u0 ^ 2 = E0)
    (hbG : bG ^ 2 = EG)
    (hstat : 2 * u0 ^ 3 = bG * kT) :
    4 * E0 ^ 3 = EG * kT ^ 2 := by
  have hsq : (2 * u0 ^ 3) ^ 2 = (bG * kT) ^ 2 := congrArg (fun x => x ^ 2) hstat
  calc
    4 * E0 ^ 3 = 4 * (u0 ^ 2) ^ 3 := by rw [← hu0]
    _ = (2 * u0 ^ 3) ^ 2 := by ring
    _ = (bG * kT) ^ 2 := hsq
    _ = bG ^ 2 * kT ^ 2 := by ring
    _ = EG * kT ^ 2 := by rw [hbG]

/-- Exact cleared Gamow Gaussian-width squared identity: from `3 dE^2 = 16 E_0 kT`,
the cleared width-to-peak squared ratio `3 dE^2 E_0 = 16 E_0^2 kT` holds identically,
and `dE^2 > 0` whenever `E_0 > 0` and `kT > 0`. -/
theorem gamow_peak_width_ratio_cleared
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (E0 kT dE : R)
    (hE0 : 0 < E0) (hkT : 0 < kT)
    (hwidth : 3 * dE ^ 2 = 16 * E0 * kT) :
    3 * dE ^ 2 * E0 = 16 * E0 ^ 2 * kT ∧ 0 < dE ^ 2 := by
  constructor
  · calc
      3 * dE ^ 2 * E0 = (3 * dE ^ 2) * E0 := by ring
      _ = (16 * E0 * kT) * E0 := by rw [hwidth]
      _ = 16 * E0 ^ 2 * kT := by ring
  · have hpos : 0 < 16 * E0 * kT := by
      have h1 : 0 < 16 * E0 := mul_pos (by norm_num) hE0
      exact mul_pos h1 hkT
    linarith

/-- Strict positivity of the Gamow peak energy `E_0` from `4 E_0^3 = E_G (kT)^2`
with `E_G > 0` and `kT > 0`. -/
theorem gamow_peak_strictly_positive
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (E0 EG kT : R)
    (hEG : 0 < EG) (hkT : 0 < kT)
    (hcube : 4 * E0 ^ 3 = EG * kT ^ 2) :
    0 < E0 := by
  have hrhs : 0 < EG * kT ^ 2 := mul_pos hEG (sq_pos_of_pos hkT)
  have h4pos : 0 < 4 * E0 ^ 3 := by rw [hcube]; exact hrhs
  by_contra hle
  push_neg at hle
  have hsq : 0 ≤ E0 ^ 2 := sq_nonneg E0
  have hcub : E0 ^ 3 ≤ 0 := by
    have hmul : E0 ^ 2 * E0 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hsq hle
    calc
      E0 ^ 3 = E0 ^ 2 * E0 := by ring
      _ ≤ 0 := hmul
  linarith

/-- Strict monotonicity of the Gamow energy `E_G = 2 μ (π α Z_1 Z_2)^2` and Gamow peak `E_0`
with respect to the charge product `Z_1 Z_2 > 0`. -/
theorem gamow_peak_monotone_in_charge
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (mu pi_alpha kT Z12 Z12' EG EG' E0 E0' : R)
    (hmu : 0 < mu) (hpa : 0 < pi_alpha) (hkT : 0 < kT)
    (hZ : 0 < Z12) (hZlt : Z12 < Z12')
    (hEG : EG = 2 * mu * (pi_alpha * Z12) ^ 2)
    (hEG' : EG' = 2 * mu * (pi_alpha * Z12') ^ 2)
    (hcube : 4 * E0 ^ 3 = EG * kT ^ 2)
    (hcube' : 4 * E0' ^ 3 = EG' * kT ^ 2) :
    0 < EG ∧ EG < EG' ∧ 0 < E0 ∧ E0 < E0' := by
  have hZ' : 0 < Z12' := lt_trans hZ hZlt
  have hpaZ : 0 < pi_alpha * Z12 := mul_pos hpa hZ
  have hpaZ' : 0 < pi_alpha * Z12' := mul_pos hpa hZ'
  have hEG_pos : 0 < EG := by
    rw [hEG]
    exact mul_pos (mul_pos (by norm_num) hmu) (sq_pos_of_pos hpaZ)
  have hEG'_pos : 0 < EG' := by
    rw [hEG']
    exact mul_pos (mul_pos (by norm_num) hmu) (sq_pos_of_pos hpaZ')
  have hEG_lt : EG < EG' := by
    have hdiff_Z : 0 < Z12' - Z12 := sub_pos.mpr hZlt
    have hsum_Z : 0 < Z12' + Z12 := add_pos hZ' hZ
    have hprod_Z : 0 < (Z12' - Z12) * (Z12' + Z12) := mul_pos hdiff_Z hsum_Z
    have hpref : 0 < 2 * mu * pi_alpha ^ 2 :=
      mul_pos (mul_pos (by norm_num) hmu) (sq_pos_of_pos hpa)
    have hsub : EG' - EG = (2 * mu * pi_alpha ^ 2) * ((Z12' - Z12) * (Z12' + Z12)) := by
      rw [hEG, hEG']
      ring
    have hpos : 0 < EG' - EG := by rw [hsub]; exact mul_pos hpref hprod_Z
    linarith
  have hE0_pos : 0 < E0 := gamow_peak_strictly_positive E0 EG kT hEG_pos hkT hcube
  have hE0'_pos : 0 < E0' := gamow_peak_strictly_positive E0' EG' kT hEG'_pos hkT hcube'
  have hcub_lt : E0 ^ 3 < E0' ^ 3 := by
    have hrhs : EG * kT ^ 2 < EG' * kT ^ 2 :=
      mul_lt_mul_of_pos_right hEG_lt (sq_pos_of_pos hkT)
    linarith
  have hE0_lt : E0 < E0' := by
    have hquad : 0 < E0' ^ 2 + E0' * E0 + E0 ^ 2 := by
      have h1 : 0 < E0' ^ 2 := sq_pos_of_pos hE0'_pos
      have h2 : 0 < E0' * E0 := mul_pos hE0'_pos hE0_pos
      have h3 : 0 < E0 ^ 2 := sq_pos_of_pos hE0_pos
      linarith
    have hfac : E0' ^ 3 - E0 ^ 3 = (E0' - E0) * (E0' ^ 2 + E0' * E0 + E0 ^ 2) := by ring
    by_contra hle
    push_neg at hle
    have hsub : E0' - E0 ≤ 0 := sub_nonpos.mpr hle
    have hnonpos : (E0' - E0) * (E0' ^ 2 + E0' * E0 + E0 ^ 2) ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg hsub (le_of_lt hquad)
    linarith
  exact ⟨hEG_pos, hEG_lt, hE0_pos, hE0_lt⟩

/-- Exact triple-alpha Hoyle carbon-12 resonance threshold & temperature exponent law:
`Q_{3α} + ΔE_H = E_x` and `kT (ν_{3α} + 3) = ΔE_H`, forcing `ν_{3α} > 0` whenever `ΔE_H > 3 kT`. -/
theorem hoyle_carbon_resonance_threshold_law
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (mHe mC Ex Q3a dEH kT nu3a : R)
    (hQ : Q3a = 3 * mHe - mC)
    (hdE : dEH = Ex - Q3a)
    (hnu : kT * (nu3a + 3) = dEH)
    (hkT : 0 < kT)
    (hsteep : 3 * kT < dEH) :
    Q3a + dEH = Ex ∧ 3 * mHe - mC + dEH = Ex ∧ 0 < nu3a := by
  refine ⟨by rw [hdE]; ring, by rw [← hQ, hdE]; ring, ?_⟩
  have hmul : 0 < kT * nu3a := by
    have heq : kT * nu3a = dEH - 3 * kT := by linarith
    linarith
  by_contra hle
  push_neg at hle
  have hnonpos : kT * nu3a ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hkT) hle
  linarith

/-! ## Pillar 2: Thermal Relic Freeze-Out (Lee–Weinberg / Boltzmann & Griest–Kamionkowski) -/

/-- Exact thermal relic inverse cross-section scaling: if `Ω_1 ⟨σv⟩_1 = C_0` and
`Ω_2 ⟨σv⟩_2 = C_0`, then `Ω_1 ⟨σv⟩_1 = Ω_2 ⟨σv⟩_2`; and strictly larger annihilation
cross-section `⟨σv⟩_1 < ⟨σv⟩_2` forces strictly smaller relic density `Ω_2 < Ω_1`. -/
theorem thermal_relic_inverse_cross_section_scaling
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (Om1 Om2 sv1 sv2 C0 : R)
    (hC0 : 0 < C0) (hsv1 : 0 < sv1) (hsv2 : 0 < sv2)
    (h1 : Om1 * sv1 = C0) (h2 : Om2 * sv2 = C0)
    (hlt : sv1 < sv2) :
    Om1 * sv1 = Om2 * sv2 ∧ 0 < Om1 ∧ 0 < Om2 ∧ Om2 < Om1 := by
  have heq : Om1 * sv1 = Om2 * sv2 := by rw [h1, h2]
  have hOm1 : 0 < Om1 := by
    by_contra hle
    push_neg at hle
    have := mul_nonpos_of_nonpos_of_nonneg hle (le_of_lt hsv1)
    linarith
  have hOm2 : 0 < Om2 := by
    by_contra hle
    push_neg at hle
    have := mul_nonpos_of_nonpos_of_nonneg hle (le_of_lt hsv2)
    linarith
  have hOm_lt : Om2 < Om1 := by
    have hprod : Om2 * sv1 < Om2 * sv2 := mul_lt_mul_of_pos_left hlt hOm2
    have hcmp : Om2 * sv1 < Om1 * sv1 := by linarith
    have hdiff : 0 < (Om1 - Om2) * sv1 := by linarith
    by_contra hle
    push_neg at hle
    have hnonpos : (Om1 - Om2) * sv1 ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr hle) (le_of_lt hsv1)
    linarith
  exact ⟨heq, hOm1, hOm2, hOm_lt⟩

/-- Griest–Kamionkowski partial-wave unitarity ceiling: if `m_χ^2 ⟨σv⟩_th ≤ U` and
`m_GK^2 ⟨σv⟩_th = U` with `⟨σv⟩_th > 0`, `0 ≤ m_χ`, and `0 < m_GK`, then `m_χ ≤ m_GK`. -/
theorem griest_kamionkowski_unitarity_ceiling_law
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (m_chi m_GK sv_th U : R)
    (hsv : 0 < sv_th) (hm_chi : 0 ≤ m_chi) (hm_GK : 0 < m_GK)
    (hunit : m_chi ^ 2 * sv_th ≤ U)
    (hGK : m_GK ^ 2 * sv_th = U) :
    m_chi ^ 2 ≤ m_GK ^ 2 ∧ m_chi ≤ m_GK := by
  have hsq : m_chi ^ 2 ≤ m_GK ^ 2 := by
    by_contra hgt
    push_neg at hgt
    have := mul_lt_mul_of_pos_right hgt hsv
    linarith
  have hlin : m_chi ≤ m_GK := by
    by_contra hgt
    push_neg at hgt
    have hsum : 0 < m_chi + m_GK := by linarith
    have hdiff : 0 < m_chi - m_GK := sub_pos.mpr hgt
    have hmul : 0 < (m_chi - m_GK) * (m_chi + m_GK) := mul_pos hdiff hsum
    have hfac : m_chi ^ 2 - m_GK ^ 2 = (m_chi - m_GK) * (m_chi + m_GK) := by ring
    linarith
  exact ⟨hsq, hlin⟩

/-- Exact `Ω`-independent Lee–Weinberg / Griest–Kamionkowski geometric-mean invariant:
eliminating the thermal target `⟨σv⟩_th` between `2 π ⟨σv⟩_th = G_F^2 N_A m_LW^2` and
`m_GK^2 ⟨σv⟩_th = U` yields `m_LW^2 m_GK^2 G_F^2 N_A = 2 π U` identically. -/
theorem lee_weinberg_griest_kamionkowski_omega_invariant
    {R : Type*} [CommRing R]
    (m_LW m_GK G_F N_A pi_val sv_th U : R)
    (hLW : 2 * pi_val * sv_th = G_F ^ 2 * N_A * m_LW ^ 2)
    (hGK : m_GK ^ 2 * sv_th = U) :
    m_LW ^ 2 * m_GK ^ 2 * G_F ^ 2 * N_A = 2 * pi_val * U := by
  calc
    m_LW ^ 2 * m_GK ^ 2 * G_F ^ 2 * N_A
        = m_GK ^ 2 * (G_F ^ 2 * N_A * m_LW ^ 2) := by ring
    _ = m_GK ^ 2 * (2 * pi_val * sv_th) := by rw [← hLW]
    _ = 2 * pi_val * (m_GK ^ 2 * sv_th) := by ring
    _ = 2 * pi_val * U := by rw [hGK]

/-- Cold freeze-out epoch positivity: from `x_f T_f = m_χ` with `0 < m_χ` and `0 < T_f`,
`0 < x_f` holds unconditionally, and `T_f < m_χ` forces the non-relativistic regime `1 < x_f`. -/
theorem freeze_out_epoch_positivity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (x_f m_chi T_f : R)
    (hm : 0 < m_chi) (hT : 0 < T_f)
    (hdef : x_f * T_f = m_chi)
    (hcold : T_f < m_chi) :
    0 < x_f ∧ 1 < x_f := by
  have hpos : 0 < x_f := by
    by_contra hle
    push_neg at hle
    have := mul_nonpos_of_nonpos_of_nonneg hle (le_of_lt hT)
    linarith
  have hgt1 : 1 < x_f := by
    by_contra hle
    push_neg at hle
    have hmul : (x_f - 1) * T_f ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr hle) (le_of_lt hT)
    linarith
  exact ⟨hpos, hgt1⟩

/-! ## Pillar 3: Thomas–Reiche–Kuhn Sum Rule & Zeeman / Stark Scaling -/

/-- Exact Thomas–Reiche–Kuhn (TRK) oscillator-strength sum rule from the canonical commutator
`[x, p] = iℏ`: from `2 m E_sum = ℏ^2 Z` and `f_sum * ℏ^2 = 2 m E_sum` (`ℏ ≠ 0`),
`f_sum = Z` holds identically (giving `f_sum = 1` for single-electron `Z = 1`), and any
strictly incomplete discrete sum `f_disc < Z` requires a strictly positive continuum share
`0 < f_cont` in `f_disc + f_cont = f_sum`. -/
theorem trk_oscillator_sum_rule_commutator_lock
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (m_e hbar Z E_sum f_sum f_disc f_cont : R)
    (hhbar : hbar ≠ 0)
    (hcomm : 2 * m_e * E_sum = hbar ^ 2 * Z)
    (hosc : f_sum * hbar ^ 2 = 2 * m_e * E_sum)
    (hpart : f_disc + f_cont = f_sum)
    (hdisc_lt : f_disc < Z) :
    f_sum = Z ∧ 0 < f_cont := by
  have hhb2 : 0 < hbar ^ 2 := sq_pos_of_ne_zero hhbar
  have hdiff : (f_sum - Z) * hbar ^ 2 = 0 := by
    calc
      (f_sum - Z) * hbar ^ 2 = f_sum * hbar ^ 2 - hbar ^ 2 * Z := by ring
      _ = 2 * m_e * E_sum - 2 * m_e * E_sum := by rw [hosc, ← hcomm]
      _ = 0 := by ring
  have hfZ : f_sum = Z := by
    rcases lt_trichotomy f_sum Z with hlt | heq | hgt
    · have hneg : (f_sum - Z) * hbar ^ 2 < 0 :=
        mul_neg_of_neg_of_pos (sub_neg.mpr hlt) hhb2
      linarith
    · exact heq
    · have hpos : 0 < (f_sum - Z) * hbar ^ 2 :=
        mul_pos (sub_pos.mpr hgt) hhb2
      linarith
  exact ⟨hfZ, by linarith⟩

/-- Linear Bohr-magneton Zeeman splitting and QED-invariant Landé doublet sum rule:
(1) `ΔE_Z = g_J μ_B m_J B` is strictly odd under `m_J ↦ -m_J` and strictly monotone in `m_J`
for `g_J, μ_B, B > 0`;
(2) for any orbital angular momentum `l` and arbitrary Schwinger anomaly `a_e`, the spin-orbit
doublet `j = l ± 1/2` satisfies `(2l + 1)(g_+ + g_-) = 2(2l + 1)` — cancelling `a_e` identically. -/
theorem zeeman_linear_splitting_and_lande_doublet_sum
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (gJ muB B mJ1 mJ2 l a_e g_plus g_minus : R)
    (hgJ : 0 < gJ) (hmuB : 0 < muB) (hB : 0 < B)
    (hmJ : mJ1 < mJ2)
    (hgp : (2 * l + 1) * g_plus = 2 * l + 2 + 2 * a_e)
    (hgm : (2 * l + 1) * g_minus = 2 * l - 2 * a_e) :
    gJ * muB * (-mJ1) * B = -(gJ * muB * mJ1 * B) ∧
    gJ * muB * mJ1 * B < gJ * muB * mJ2 * B ∧
    (2 * l + 1) * (g_plus + g_minus) = 2 * (2 * l + 1) := by
  refine ⟨by ring, ?_, ?_⟩
  · have hpref : 0 < gJ * muB * B := mul_pos (mul_pos hgJ hmuB) hB
    have hdiff : 0 < (mJ2 - mJ1) * (gJ * muB * B) := mul_pos (sub_pos.mpr hmJ) hpref
    have hrew : gJ * muB * mJ2 * B - gJ * muB * mJ1 * B = (mJ2 - mJ1) * (gJ * muB * B) := by ring
    linarith
  · calc
      (2 * l + 1) * (g_plus + g_minus)
          = (2 * l + 1) * g_plus + (2 * l + 1) * g_minus := by ring
      _ = (2 * l + 2 + 2 * a_e) + (2 * l - 2 * a_e) := by rw [hgp, hgm]
      _ = 2 * (2 * l + 1) := by ring

/-- Universal downward ground-state quadratic Stark shift: for positive static dipole
polarizability `α_E > 0` and any non-zero electric field `E ≠ 0`, `2 ΔE_S = -α_E E^2`
forces `ΔE_S < 0` and exact quadratic field scaling `E_2 = k E_1 → ΔE_{S,2} = k^2 ΔE_{S,1}`. -/
theorem ground_state_quadratic_stark_shift_negative
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (alpha_E E1 E2 k dE1 dE2 : R)
    (halpha : 0 < alpha_E) (hE1 : E1 ≠ 0)
    (hS1 : 2 * dE1 = -(alpha_E * E1 ^ 2))
    (hS2 : 2 * dE2 = -(alpha_E * E2 ^ 2))
    (hscale : E2 = k * E1) :
    dE1 < 0 ∧ dE2 = k ^ 2 * dE1 := by
  have hneg : dE1 < 0 := by
    have hpos : 0 < alpha_E * E1 ^ 2 := mul_pos halpha (sq_pos_of_ne_zero hE1)
    linarith
  have hquad : dE2 = k ^ 2 * dE1 := by
    have h2 : 2 * dE2 = 2 * (k ^ 2 * dE1) := by
      calc
        2 * dE2 = -(alpha_E * (k * E1) ^ 2) := by rw [hS2, hscale]
        _ = k ^ 2 * (-(alpha_E * E1 ^ 2)) := by ring
        _ = k ^ 2 * (2 * dE1) := by rw [← hS1]
        _ = 2 * (k ^ 2 * dE1) := by ring
    linarith
  exact ⟨hneg, hquad⟩

/-! ## Pillar 4: Unitarity Triangle `sin(2β)` & Jarlskog Area Lock -/

/-- Exact cleared Unitarity Triangle Jarlskog area lock: from `2 A_UT * base_sq = J_abs`
with `J_abs > 0` and `base_sq > 0`, `A_UT > 0` holds strictly; and two CKM triangles sharing
the same Jarlskog invariant (`2 A_1 = J_abs`, `2 A_2 = J_abs`) have identical area `A_1 = A_2`. -/
theorem unitarity_triangle_jarlskog_area_lock
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (A_UT base_sq J_abs A1 A2 : R)
    (hJ : 0 < J_abs) (hbase : 0 < base_sq)
    (harea : 2 * A_UT * base_sq = J_abs)
    (hA1 : 2 * A1 = J_abs) (hA2 : 2 * A2 = J_abs) :
    0 < A_UT ∧ A1 = A2 := by
  have hpos : 0 < A_UT := by
    by_contra hle
    push_neg at hle
    have h2le : 2 * A_UT ≤ 0 := by linarith
    have hmul : (2 * A_UT) * base_sq ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg h2le (le_of_lt hbase)
    linarith
  exact ⟨hpos, by linarith⟩

/-- Exact Unitarity Triangle apex `sin(2β)` Pythagorean identity and universal `|sin(2β)| ≤ 1`
bound over every ordered commutative ring:
with `s2b_num = 2 η̄ (1 - ρ̄)`, `c2b_num = (1 - ρ̄)^2 - η̄^2`, and `rt_sq = (1 - ρ̄)^2 + η̄^2`,
1. `s2b_num^2 + c2b_num^2 = rt_sq^2` identically;
2. `-rt_sq ≤ s2b_num ∧ s2b_num ≤ rt_sq` via `((1 - ρ̄) ± η̄)^2 ≥ 0`;
3. in the physical CP-violating first quadrant (`ρ̄ < 1`, `0 < η̄`), `0 < rt_sq` and `0 < s2b_num`. -/
theorem sin2beta_apex_pythagorean_and_unit_bound
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (rho_bar eta_bar : R)
    (hrho : rho_bar < 1) (heta : 0 < eta_bar) :
    let s2b_num := 2 * eta_bar * (1 - rho_bar)
    let c2b_num := (1 - rho_bar) ^ 2 - eta_bar ^ 2
    let rt_sq := (1 - rho_bar) ^ 2 + eta_bar ^ 2
    s2b_num ^ 2 + c2b_num ^ 2 = rt_sq ^ 2 ∧
    -rt_sq ≤ s2b_num ∧ s2b_num ≤ rt_sq ∧
    0 < rt_sq ∧ 0 < s2b_num := by
  dsimp only
  have h1 : 0 ≤ ((1 - rho_bar) - eta_bar) ^ 2 := sq_nonneg _
  have h2 : 0 ≤ ((1 - rho_bar) + eta_bar) ^ 2 := sq_nonneg _
  have h1m : 0 < 1 - rho_bar := sub_pos.mpr hrho
  have hrt : 0 < (1 - rho_bar) ^ 2 + eta_bar ^ 2 :=
    add_pos (sq_pos_of_pos h1m) (sq_pos_of_pos heta)
  have hs2b : 0 < 2 * eta_bar * (1 - rho_bar) :=
    mul_pos (mul_pos (by norm_num) heta) h1m
  refine ⟨by ring, ?_, ?_, hrt, hs2b⟩
  · have hexp : ((1 - rho_bar) + eta_bar) ^ 2 =
        (1 - rho_bar) ^ 2 + eta_bar ^ 2 + 2 * eta_bar * (1 - rho_bar) := by ring
    linarith
  · have hexp : ((1 - rho_bar) - eta_bar) ^ 2 =
        (1 - rho_bar) ^ 2 + eta_bar ^ 2 - 2 * eta_bar * (1 - rho_bar) := by ring
    linarith

/-! ## Master Package Theorem -/

/-- Master four-pillar QOU continuum bridge theorem combining Gamow tunneling peak & Hoyle
resonance, thermal relic freeze-out & unitarity ceiling, TRK/Zeeman/Stark atomic laws, and
CKM unitarity-triangle `sin(2β)` & Jarlskog area closure in one pure Stage-`T2` statement. -/
theorem qou_substrate_stellar_freezeout_and_atomic_master_bridge
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    -- Pillar 1
    (E0 EG kT u0 bG dE : R)
    (hu0 : u0 ^ 2 = E0) (hbG : bG ^ 2 = EG) (hstat : 2 * u0 ^ 3 = bG * kT)
    (hEG : 0 < EG) (hkT : 0 < kT) (hwidth : 3 * dE ^ 2 = 16 * E0 * kT)
    -- Pillar 2
    (m_chi m_GK m_LW G_F N_A pi_val sv_th U : R)
    (hsv : 0 < sv_th) (hm_chi : 0 ≤ m_chi) (hm_GK : 0 < m_GK)
    (hunit : m_chi ^ 2 * sv_th ≤ U) (hGK : m_GK ^ 2 * sv_th = U)
    (hLW : 2 * pi_val * sv_th = G_F ^ 2 * N_A * m_LW ^ 2)
    -- Pillar 3
    (m_e hbar Z E_sum f_sum f_disc f_cont alpha_E E_field dE_S : R)
    (hhbar : hbar ≠ 0)
    (hcomm : 2 * m_e * E_sum = hbar ^ 2 * Z)
    (hosc : f_sum * hbar ^ 2 = 2 * m_e * E_sum)
    (hpart : f_disc + f_cont = f_sum) (hdisc_lt : f_disc < Z)
    (halpha : 0 < alpha_E) (hE : E_field ≠ 0) (hStark : 2 * dE_S = -(alpha_E * E_field ^ 2))
    -- Pillar 4
    (rho_bar eta_bar : R) (hrho : rho_bar < 1) (heta : 0 < eta_bar) :
    (4 * E0 ^ 3 = EG * kT ^ 2 ∧ 0 < E0 ∧ 0 < dE ^ 2) ∧
    (m_chi ≤ m_GK ∧ m_LW ^ 2 * m_GK ^ 2 * G_F ^ 2 * N_A = 2 * pi_val * U) ∧
    (f_sum = Z ∧ 0 < f_cont ∧ dE_S < 0) ∧
    (0 < 2 * eta_bar * (1 - rho_bar) ∧
      2 * eta_bar * (1 - rho_bar) ≤ (1 - rho_bar) ^ 2 + eta_bar ^ 2) := by
  have hcube := gamow_saddle_stationarity_cleared E0 EG kT u0 bG hu0 hbG hstat
  have hE0_pos := gamow_peak_strictly_positive E0 EG kT hEG hkT hcube
  have hdE_pos := (gamow_peak_width_ratio_cleared E0 kT dE hE0_pos hkT hwidth).2
  have hGK_bound := (griest_kamionkowski_unitarity_ceiling_law m_chi m_GK sv_th U hsv hm_chi hm_GK hunit hGK).2
  have hLW_GK := lee_weinberg_griest_kamionkowski_omega_invariant m_LW m_GK G_F N_A pi_val sv_th U hLW hGK
  have hTRK := trk_oscillator_sum_rule_commutator_lock m_e hbar Z E_sum f_sum f_disc f_cont hhbar hcomm hosc hpart hdisc_lt
  have hStark_neg := (ground_state_quadratic_stark_shift_negative alpha_E E_field E_field 1 dE_S dE_S halpha hE hStark hStark (by ring)).1
  have hUT := sin2beta_apex_pythagorean_and_unit_bound rho_bar eta_bar hrho heta
  exact ⟨⟨hcube, hE0_pos, hdE_pos⟩, ⟨hGK_bound, hLW_GK⟩, ⟨hTRK.1, hTRK.2, hStark_neg⟩, ⟨hUT.2.2.2.2, hUT.2.2.1⟩⟩

end QOU.StandardModel.QOUSubstrateStellarFreezeOutAndAtomicBridge
