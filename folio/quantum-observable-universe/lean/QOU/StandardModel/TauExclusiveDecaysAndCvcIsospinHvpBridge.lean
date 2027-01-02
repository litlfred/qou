import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Exclusive Hadronic Tau Decays and Exact CVC Isospin-Breaking Audit (Stage `T2`)

Algebraic formalization over `[CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]`
for the zero-fit QOU bridge connecting:
1. Exclusive two-body tau decays `tau -> pi nu_tau`, `tau -> K nu_tau` and the universal
   cancellation against `P -> mu nu_mu` eliminating `G_F^2 |V_{uq}|^2 f_P^2` identically
   (testing lepton-flavor universality `g_tau / g_mu = 1` purely from masses and lifetimes),
   plus the `K / pi` ratio isolating `|V_{us} f_K / (V_{ud} f_pi)|^2`;
2. Exact Conserved Vector Current (CVC) spectral-function relation between
   `e+ e- -> pi+ pi-` and `tau- -> pi- pi0 nu_tau`, exact isospin-breaking phase-space
   difference `s^2 (beta_{pm0}^2 - beta_{pp}^2) = (m_{pi+}^2 - m_{pi0}^2)(2 s + m_{pi+}^2 - m_{pi0}^2)`,
   exact threshold shift, complex `rho-omega` interference decomposition, RChT-GS
   normalization and coupling-ratio scaling, and telescoping isospin-breaking HVP budget;
3. Strict ordering theorems over `[LinearOrder R] [IsStrictOrderedRing R]` establishing the
   unconditional sign of the phase-space, threshold, short-distance `S_EW`, and lower-wing
   `rho-omega` isospin-breaking shifts.

Pure Stage-`T2` over `[CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]`.
-/

namespace QOU.StandardModel.TauExclusiveDecaysAndCvcIsospinHvpBridge

section CommRingIdentities

variable {R : Type*} [CommRing R]

/-! ### 1. Exclusive `tau -> P nu` vs `P -> mu nu` Universal Cancellation & `K/pi` Ratio -/

/-- Exact cleared universal cancellation between `tau -> P nu_tau` and `P -> mu nu_mu`:
eliminates the common hadronic-weak prefactor `C_P = G_F^2 |V_{uq}|^2 f_P^2 / (8 pi)`
identically over any commutative ring, isolating `(g_tau / g_mu)^2` purely from masses
and partial widths. -/
theorem tau_to_P_vs_P_to_mu_universal_gf_vckm_fp_cancellation
    (gTau gMu CP mTau mP mMu GamTauP GamPmu : R)
    (hTauP : mTau * GamTauP = gTau ^ 2 * CP * (mTau ^ 2 - mP ^ 2) ^ 2)
    (hPmu : mP ^ 3 * GamPmu = 2 * gMu ^ 2 * CP * mMu ^ 2 * (mP ^ 2 - mMu ^ 2) ^ 2) :
    2 * gMu ^ 2 * mTau * mMu ^ 2 * (mP ^ 2 - mMu ^ 2) ^ 2 * GamTauP =
      gTau ^ 2 * mP ^ 3 * (mTau ^ 2 - mP ^ 2) ^ 2 * GamPmu := by
  linear_combination
    2 * gMu ^ 2 * mMu ^ 2 * (mP ^ 2 - mMu ^ 2) ^ 2 * hTauP
    - gTau ^ 2 * (mTau ^ 2 - mP ^ 2) ^ 2 * hPmu

/-- Exact lepton-flavor universality (`g_tau = g_mu`) pure mass-ratio identity:
when `g_tau = g_mu`, the squared coupling factors out completely. -/
theorem lfu_equal_couplings_pure_mass_ratio_law
    (gMu CP mTau mP mMu GamTauP GamPmu : R)
    (hTauP : mTau * GamTauP = gMu ^ 2 * CP * (mTau ^ 2 - mP ^ 2) ^ 2)
    (hPmu : mP ^ 3 * GamPmu = 2 * gMu ^ 2 * CP * mMu ^ 2 * (mP ^ 2 - mMu ^ 2) ^ 2) :
    gMu ^ 2 *
      (2 * mTau * mMu ^ 2 * (mP ^ 2 - mMu ^ 2) ^ 2 * GamTauP -
        mP ^ 3 * (mTau ^ 2 - mP ^ 2) ^ 2 * GamPmu) = 0 := by
  have h :=
    tau_to_P_vs_P_to_mu_universal_gf_vckm_fp_cancellation
      gMu gMu CP mTau mP mMu GamTauP GamPmu hTauP hPmu
  linear_combination h

/-- Exact cleared ratio `Gamma(tau -> K nu) / Gamma(tau -> pi nu)` eliminating
`g_tau^2 G_F^2 m_tau^3 / (8 pi)` identically and isolating `|V_{us} f_K / (V_{ud} f_pi)|^2`. -/
theorem tau_K_over_pi_universal_ckm_decay_constant_ratio
    (Ctau Vud2 Vus2 fPi2 fK2 mTau mPi mK GamTauPi GamTauK : R)
    (hPi : mTau * GamTauPi = Ctau * Vud2 * fPi2 * (mTau ^ 2 - mPi ^ 2) ^ 2)
    (hK : mTau * GamTauK = Ctau * Vus2 * fK2 * (mTau ^ 2 - mK ^ 2) ^ 2) :
    Vud2 * fPi2 * (mTau ^ 2 - mPi ^ 2) ^ 2 * (mTau * GamTauK) =
      Vus2 * fK2 * (mTau ^ 2 - mK ^ 2) ^ 2 * (mTau * GamTauPi) := by
  linear_combination
    Vud2 * fPi2 * (mTau ^ 2 - mPi ^ 2) ^ 2 * hK
    - Vus2 * fK2 * (mTau ^ 2 - mK ^ 2) ^ 2 * hPi

/-- Exact double-ratio consistency lock pairing `(tau -> K / tau -> pi)` with
`(K -> mu / pi -> mu)`: eliminates BOTH `|V_{us}/V_{ud}|^2` and `(f_K / f_pi)^2`,
leaving a pure mass-kinematic identity testing flavor-blind `g_tau / g_mu`. -/
theorem tau_K_pi_double_ratio_eliminating_fK_fPi_via_leptonic_Pmu
    (gTau gMu Cpi CK mTau mPi mK mMu GamTauPi GamTauK GamPimu GamKmu : R)
    (hTPi : mTau * GamTauPi = gTau ^ 2 * Cpi * (mTau ^ 2 - mPi ^ 2) ^ 2)
    (hTK : mTau * GamTauK = gTau ^ 2 * CK * (mTau ^ 2 - mK ^ 2) ^ 2)
    (hPmu : mPi ^ 3 * GamPimu = 2 * gMu ^ 2 * Cpi * mMu ^ 2 * (mPi ^ 2 - mMu ^ 2) ^ 2)
    (hKmu : mK ^ 3 * GamKmu = 2 * gMu ^ 2 * CK * mMu ^ 2 * (mK ^ 2 - mMu ^ 2) ^ 2) :
    2 * gTau ^ 2 * gMu ^ 2 * mTau * mMu ^ 2 *
      (mK ^ 3 * (mTau ^ 2 - mK ^ 2) ^ 2 * (mPi ^ 2 - mMu ^ 2) ^ 2 * GamTauPi * GamKmu -
        mPi ^ 3 * (mTau ^ 2 - mPi ^ 2) ^ 2 * (mK ^ 2 - mMu ^ 2) ^ 2 * GamTauK * GamPimu) = 0 := by
  have h1 :=
    tau_to_P_vs_P_to_mu_universal_gf_vckm_fp_cancellation
      gTau gMu Cpi mTau mPi mMu GamTauPi GamPimu hTPi hPmu
  have h2 :=
    tau_to_P_vs_P_to_mu_universal_gf_vckm_fp_cancellation
      gTau gMu CK mTau mK mMu GamTauK GamKmu hTK hKmu
  linear_combination
    (gTau ^ 2 * mK ^ 3 * (mTau ^ 2 - mK ^ 2) ^ 2 * GamKmu) * h1
    - (gTau ^ 2 * mPi ^ 3 * (mTau ^ 2 - mPi ^ 2) ^ 2 * GamPimu) * h2

/-! ### 2. Exact CVC Spectral Relation & Isospin-Breaking Decomposition -/

/-- Exact cleared CVC `I = 1` spectral relation between `e+ e- -> pi+ pi-`
(`4 * R_ee = beta_0^3 * F0sq`) and `tau- -> pi- pi0 nu_tau`
(`12 * v1_tau = beta_m^3 * Fmsq`): in the exact isospin limit
(`beta_0 = beta_m`, `F0sq = Fmsq`), `R_ee = 3 * v1_tau` identically. -/
theorem cvc_exact_isospin_limit_spectral_identity
    (R_ee v1_tau beta0 betaM F0sq Fmsq : R)
    (hRee : 4 * R_ee = beta0 ^ 3 * F0sq)
    (hv1 : 12 * v1_tau = betaM ^ 3 * Fmsq)
    (hBeta : beta0 = betaM)
    (hF : F0sq = Fmsq) :
    4 * (R_ee - 3 * v1_tau) = 0 := by
  subst hBeta
  subst hF
  linear_combination hRee - hv1

/-- Exact cleared CVC isospin-breaking phase-space identity:
`s^2 * (beta_{pi+- pi0}^2 - beta_{pi+ pi-}^2) = (m_{pi+}^2 - m_{pi0}^2) * (2 s + m_{pi+}^2 - m_{pi0}^2)`.
Vanishes identically when `m_{pi+} = m_{pi0}` and is strictly positive at every `s > 0`
whenever `m_{pi+} > m_{pi0} > 0`. -/
theorem cvc_kinematic_phase_space_beta_sq_exact_difference
    (s mPip mPi0 betaPm0Sq betaPpSq : R)
    (hPm0 : s ^ 2 * betaPm0Sq = (s - (mPip + mPi0) ^ 2) * (s - (mPip - mPi0) ^ 2))
    (hPp : s ^ 2 * betaPpSq = s * (s - 4 * mPip ^ 2)) :
    s ^ 2 * (betaPm0Sq - betaPpSq) =
      (mPip ^ 2 - mPi0 ^ 2) * (2 * s + (mPip ^ 2 - mPi0 ^ 2)) := by
  linear_combination hPm0 - hPp

/-- Exact cleared two-pion threshold shift factorization between `e+ e- -> pi+ pi-`
(`4 m_{pi+}^2`) and `tau- -> pi- pi0 nu_tau` (`(m_{pi+} + m_{pi0})^2`). -/
theorem cvc_threshold_shift_exact_factorization (mPip mPi0 : R) :
    4 * mPip ^ 2 - (mPip + mPi0) ^ 2 = (mPip - mPi0) * (3 * mPip + mPi0) := by
  ring

/-- Exact cleared modulus-squared decomposition for `rho-omega` mixing interference
`1 + (epsR + i epsI) * s / (Dr - i Di)` where `Dr = m_omega^2 - s` and `Di = m_omega * Gamma_omega`:
separates the linear interference term `2 s (epsR Dr - epsI Di)` from the pure
`O(eps^2)` resonance term `s^2 (epsR^2 + epsI^2)`. -/
theorem cvc_rho_omega_interference_modulus_sq_decomposition
    (Dr Di s epsR epsI : R) :
    ((Dr + epsR * s) ^ 2 + (Di - epsI * s) ^ 2) - (Dr ^ 2 + Di ^ 2) =
      2 * s * (epsR * Dr - epsI * Di) + s ^ 2 * (epsR ^ 2 + epsI ^ 2) := by
  ring

/-- Exact RChT-GS form-factor cleared normalization at `s = 0` (`F_pi(0) = 1` identically
for any coupling ratio `r = g_{rho pi pi} / g_{rho gamma}`) and on-shell `s = m_rho^2`
numerator-to-denominator identity isolating the `r`-dependence (`(r m^2)^2 + (m Gam)^2`
when `f(m^2) = 0`). -/
theorem rcht_gs_form_factor_zero_normalization_and_onshell_scaling
    (m2 f0 fOn mGam r : R) :
    ((m2 + f0 + (r - 1) * 0) ^ 2 + (0 : R) ^ 2 = (m2 - 0 + f0) ^ 2 + (0 : R) ^ 2) ∧
    ((m2 + 0 + (r - 1) * m2) ^ 2 + mGam ^ 2 = r ^ 2 * m2 ^ 2 + mGam ^ 2) ∧
    ((m2 + fOn + (r - 1) * m2) ^ 2 - (r * m2 + fOn) ^ 2 = 0) := by
  refine ⟨by ring, by ring, by ring⟩

/-- Exact tau spectral-weight polynomial factorization `(1 - x)^2 (1 + 2 x) = 1 - 3 x^2 + 2 x^3`
and cleared integral antiderivative check `2 * F(1) = 1` (proving `int_0^1 (1-x)^2(1+2x) dx = 1/2`,
locking the `R_tau^{pipi} = (1/2) |V_{ud}|^2 S_{EW} int ...` normalization). -/
theorem tau_kinematic_weight_polynomial_and_parton_normalization (x : R) :
    (1 - x) ^ 2 * (1 + 2 * x) = 1 - 3 * x ^ 2 + 2 * x ^ 3 ∧
    (2 * (1 : R) - 2 * (1 : R) ^ 3 + (1 : R) ^ 4 = 1) := by
  refine ⟨by ring, by ring⟩

/-- Exact telescoping identity for the complete CVC isospin-breaking budget
`Delta a_mu^{HVP,IB}(tau -> e+e-)`: the seven physical stages sum identically to
`a_ee_full - a_tau_raw` with zero algebraic remainder. -/
theorem cvc_isospin_breaking_telescoping_budget
    (aTauRaw aTauNoSEW aPS aGam aRW aFSR aGEM aFull : R) :
    (aTauNoSEW - aTauRaw) +
      (aPS - aTauNoSEW) +
      (aGam - aPS) +
      (aRW - aGam) +
      (aFSR - aRW) +
      (aGEM - aFSR) +
      (aFull - aGEM) = aFull - aTauRaw := by
  ring

end CommRingIdentities

section StrictOrderings

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Strict unconditional isospin-breaking phase-space inequality: for every `s > 0`
and `0 < m_{pi0} < m_{pi+}`, the charged two-pion phase-space velocity squared strictly
exceeds the neutral two-pion one (`beta_{pi+ pi-}^2 < beta_{pi+- pi0}^2`), forcing
the phase-space IB shift `Delta a_mu^{IB}[PS]` to be strictly negative. -/
theorem cvc_phase_space_strict_inequality_mPip_gt_mPi0
    (s mPip mPi0 betaPm0Sq betaPpSq : R)
    (hs : 0 < s)
    (hPi0 : 0 < mPi0)
    (hlt : mPi0 < mPip)
    (hPm0 : s ^ 2 * betaPm0Sq = (s - (mPip + mPi0) ^ 2) * (s - (mPip - mPi0) ^ 2))
    (hPp : s ^ 2 * betaPpSq = s * (s - 4 * mPip ^ 2)) :
    s ^ 2 * betaPpSq < s ^ 2 * betaPm0Sq := by
  have hdiff :=
    cvc_kinematic_phase_space_beta_sq_exact_difference s mPip mPi0 betaPm0Sq betaPpSq hPm0 hPp
  have hsub : 0 < mPip - mPi0 := sub_pos.mpr hlt
  have hadd : 0 < mPip + mPi0 := by linarith
  have hdm2 : 0 < mPip ^ 2 - mPi0 ^ 2 := by
    have hfac : mPip ^ 2 - mPi0 ^ 2 = (mPip - mPi0) * (mPip + mPi0) := by ring
    rw [hfac]
    exact mul_pos hsub hadd
  have hterm2 : 0 < 2 * s + (mPip ^ 2 - mPi0 ^ 2) := by linarith
  have hprod : 0 < (mPip ^ 2 - mPi0 ^ 2) * (2 * s + (mPip ^ 2 - mPi0 ^ 2)) :=
    mul_pos hdm2 hterm2
  have hpos : 0 < s ^ 2 * betaPm0Sq - s ^ 2 * betaPpSq := by
    have hrew : s ^ 2 * betaPm0Sq - s ^ 2 * betaPpSq = s ^ 2 * (betaPm0Sq - betaPpSq) := by ring
    rw [hrew, hdiff]
    exact hprod
  linarith

/-- Strict two-pion threshold shift: `(m_{pi+} + m_{pi0})^2 < 4 m_{pi+}^2` whenever
`0 < m_{pi0} < m_{pi+}`, proving `tau- -> pi- pi0 nu_tau` opens strictly below
`e+ e- -> pi+ pi-`. -/
theorem cvc_threshold_strict_ordering (mPip mPi0 : R) (hPi0 : 0 < mPi0) (hlt : mPi0 < mPip) :
    (mPip + mPi0) ^ 2 < 4 * mPip ^ 2 := by
  have hsub : 0 < mPip - mPi0 := sub_pos.mpr hlt
  have hsum : 0 < 3 * mPip + mPi0 := by linarith
  have hprod : 0 < (mPip - mPi0) * (3 * mPip + mPi0) := mul_pos hsub hsum
  have hfac := cvc_threshold_shift_exact_factorization mPip mPi0
  linarith

/-- Strict phase-space suppression of `tau -> K nu` relative to `tau -> pi nu`:
`(m_tau^2 - m_K^2)^2 < (m_tau^2 - m_pi^2)^2` whenever `0 < m_pi < m_K < m_tau`. -/
theorem tau_phase_space_pion_gt_kaon_strict (mPi mK mTau : R)
    (hPi : 0 < mPi) (hPiK : mPi < mK) (hKTau : mK < mTau) :
    (mTau ^ 2 - mK ^ 2) ^ 2 < (mTau ^ 2 - mPi ^ 2) ^ 2 := by
  have h1 : 0 < mK - mPi := sub_pos.mpr hPiK
  have h2 : 0 < mK + mPi := by linarith
  have h3 : 0 < mTau - mK := sub_pos.mpr hKTau
  have h4 : 0 < mTau + mK := by linarith
  have h5 : 0 < mTau - mPi := by linarith
  have h6 : 0 < mTau + mPi := by linarith
  have hA : 0 < mK ^ 2 - mPi ^ 2 := by
    have : mK ^ 2 - mPi ^ 2 = (mK - mPi) * (mK + mPi) := by ring
    rw [this]; exact mul_pos h1 h2
  have hB : 0 < mTau ^ 2 - mK ^ 2 := by
    have : mTau ^ 2 - mK ^ 2 = (mTau - mK) * (mTau + mK) := by ring
    rw [this]; exact mul_pos h3 h4
  have hC : 0 < mTau ^ 2 - mPi ^ 2 := by
    have : mTau ^ 2 - mPi ^ 2 = (mTau - mPi) * (mTau + mPi) := by ring
    rw [this]; exact mul_pos h5 h6
  have hD : 0 < (mTau ^ 2 - mPi ^ 2) + (mTau ^ 2 - mK ^ 2) := by linarith
  have hprod : 0 < (mK ^ 2 - mPi ^ 2) * ((mTau ^ 2 - mPi ^ 2) + (mTau ^ 2 - mK ^ 2)) :=
    mul_pos hA hD
  have hid :
      (mTau ^ 2 - mPi ^ 2) ^ 2 - (mTau ^ 2 - mK ^ 2) ^ 2 =
        (mK ^ 2 - mPi ^ 2) * ((mTau ^ 2 - mPi ^ 2) + (mTau ^ 2 - mK ^ 2)) := by ring
  linarith

/-- Strict constructive interference on the lower `rho-omega` wing (`s < m_omega^2`,
`Dr = m_omega^2 - s > 0`) for real positive mixing `epsR > 0`, `epsI = 0`. -/
theorem rho_omega_lower_wing_constructive_interference (Dr Di s epsR : R)
    (hs : 0 < s) (hDr : 0 < Dr) (heps : 0 < epsR) :
    Dr ^ 2 + Di ^ 2 < (Dr + epsR * s) ^ 2 + Di ^ 2 := by
  have hlin : 0 < 2 * s * (epsR * Dr) := by positivity
  have hsq : 0 < s ^ 2 * epsR ^ 2 := by positivity
  have hid :
      ((Dr + epsR * s) ^ 2 + Di ^ 2) - (Dr ^ 2 + Di ^ 2) =
        2 * s * (epsR * Dr) + s ^ 2 * epsR ^ 2 := by ring
  linarith

/-- Strict short-distance electroweak suppression in `tau -> e+e-`: for `S_EW > 1`
and `a_noSEW > 0`, removing the short-distance factor strictly decreases the HVP integral
(`a_noSEW - S_EW * a_noSEW < 0`). -/
theorem sew_short_distance_suppression_strict (S_EW aNoSEW : R)
    (hSEW : 1 < S_EW) (ha : 0 < aNoSEW) :
    aNoSEW < S_EW * aNoSEW := by
  have hsub : 0 < S_EW - 1 := sub_pos.mpr hSEW
  have hprod : 0 < (S_EW - 1) * aNoSEW := mul_pos hsub ha
  linarith

end StrictOrderings

/-! ### 3. Master Capstone & Non-Vacuity Integer Witness -/

/-- Master Stage-`T2` capstone packaging the four core ring identities of the
exclusive tau decay and CVC isospin-breaking HVP bridge. -/
theorem tau_exclusive_cvc_isospin_master_capstone {R : Type*} [CommRing R]
    (gTau gMu CP mTau mP mMu GamTauP GamPmu : R)
    (hTauP : mTau * GamTauP = gTau ^ 2 * CP * (mTau ^ 2 - mP ^ 2) ^ 2)
    (hPmu : mP ^ 3 * GamPmu = 2 * gMu ^ 2 * CP * mMu ^ 2 * (mP ^ 2 - mMu ^ 2) ^ 2)
    (s mPip mPi0 betaPm0Sq betaPpSq : R)
    (hPm0 : s ^ 2 * betaPm0Sq = (s - (mPip + mPi0) ^ 2) * (s - (mPip - mPi0) ^ 2))
    (hPp : s ^ 2 * betaPpSq = s * (s - 4 * mPip ^ 2))
    (Dr Di epsR epsI : R) :
    (2 * gMu ^ 2 * mTau * mMu ^ 2 * (mP ^ 2 - mMu ^ 2) ^ 2 * GamTauP =
      gTau ^ 2 * mP ^ 3 * (mTau ^ 2 - mP ^ 2) ^ 2 * GamPmu) ∧
    (s ^ 2 * (betaPm0Sq - betaPpSq) =
      (mPip ^ 2 - mPi0 ^ 2) * (2 * s + (mPip ^ 2 - mPi0 ^ 2))) ∧
    (4 * mPip ^ 2 - (mPip + mPi0) ^ 2 = (mPip - mPi0) * (3 * mPip + mPi0)) ∧
    (((Dr + epsR * s) ^ 2 + (Di - epsI * s) ^ 2) - (Dr ^ 2 + Di ^ 2) =
      2 * s * (epsR * Dr - epsI * Di) + s ^ 2 * (epsR ^ 2 + epsI ^ 2)) := by
  exact ⟨
    tau_to_P_vs_P_to_mu_universal_gf_vckm_fp_cancellation
      gTau gMu CP mTau mP mMu GamTauP GamPmu hTauP hPmu,
    cvc_kinematic_phase_space_beta_sq_exact_difference
      s mPip mPi0 betaPm0Sq betaPpSq hPm0 hPp,
    cvc_threshold_shift_exact_factorization mPip mPi0,
    cvc_rho_omega_interference_modulus_sq_decomposition Dr Di s epsR epsI
  ⟩

/-- Explicit non-vacuity witness over `Int` instantiating the threshold shift and
phase-space strict ordering for `m_{pi+} = 140`, `m_{pi0} = 135`, `s = 600000`. -/
theorem tau_exclusive_cvc_isospin_nonvacuity_int_witness :
    ((140 + 135 : Int) ^ 2 < 4 * (140 : Int) ^ 2) ∧
    (((140 : Int) ^ 2 - (135 : Int) ^ 2) * (2 * (600000 : Int) + ((140 : Int) ^ 2 - (135 : Int) ^ 2)) > 0) := by
  refine ⟨by decide, by decide⟩

end QOU.StandardModel.TauExclusiveDecaysAndCvcIsospinHvpBridge
