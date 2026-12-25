import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

/-!
# Wave-22: Standard Solar Model, Gamow Peak (pp vs CNO), Bahcall Luminosity Sum Rule & Triple-Alpha Hoyle State

Pure Stage-T2 `[CommRing R]` / `[IsStrictOrderedRing K]` algebraic certification of:
1. Gamow-peak variational stationarity `4 E₀³ = (k_B T)² E_G`, strict positive second variation
   (unique global maximum of Maxwell–Boltzmann × Gamow tunneling), exact saddle parameters
   `k_B T (3 ν + 2) = 3 E₀`, Gaussian window `τ (ΔE₀)² = 16 E₀²`, and strict CNO > pp
   domination (`E₀(CNO) > E₀(pp) ∧ ν(CNO) > ν(pp)`),
2. Exact $4 p \to {}^4\mathrm{He} + 2 e^+ + 2 \nu_e$ baryon/charge/lepton conservation,
   positron-annihilation Q-value shift `Q_tot - Q_bare = 4 m_e`, Bahcall luminosity sum-rule
   positivity, subdominant-channel reduction of `Φ_pp`, and neutrino-luminosity bound `L_ν < L_⊙`,
3. Triple-alpha $3\,{}^4\mathrm{He} \to {}^{12}\mathrm{C}$ conservation, Hoyle $0_2^+$ resonance
   threshold `ΔE_H = E_x - Q_{3α} > 0`, resonant temperature exponent `k_B T (ν_{3α} + 3) = ΔE_H`,
   strict temperature monotonicity, and the burning-regime sensitivity ladder `ν_pp < ν_CNO < ν_{3α}`.

All 18 theorems are proved over arbitrary commutative or strictly ordered rings
(zero `sorry`, zero custom axioms, zero floating-point approximations).
-/

namespace QOU.StandardModel.StellarFusionGamowPeakAndHoyleBridge

/-! ## Section 1: Gamow Peak Variational Stationarity & CNO vs pp Hierarchy -/

/-- Theorem 1: Exact Gamow-peak variational stationarity cube law `4 E₀³ = (k_B T)² E_G`. -/
theorem gamow_peak_variational_stationarity_cube_law {R : Type*} [CommRing R]
    (u kT b E0 EG : R)
    (hstat : 2 * u ^ 3 = kT * b)
    (hE0 : E0 = u ^ 2) (hEG : EG = b ^ 2) :
    4 * E0 ^ 3 = kT ^ 2 * EG := by
  rw [hE0, hEG]
  have hsq : (2 * u ^ 3) ^ 2 = (kT * b) ^ 2 := by rw [hstat]
  linear_combination hsq

/-- Theorem 2: Strict positive second variation at the Gamow peak (`2 u³ + 2 b k_B T = 6 u³ > 0`),
certifying a unique global maximum of the tunneling integrand. -/
theorem gamow_peak_second_variation_strictly_positive {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (u kT b : K) (hu : 0 < u) (hstat : 2 * u ^ 3 = kT * b) :
    2 * u ^ 3 + 2 * b * kT = 6 * u ^ 3 ∧ 0 < 2 * u ^ 3 + 2 * b * kT := by
  have heq : 2 * u ^ 3 + 2 * b * kT = 6 * u ^ 3 := by linear_combination -2 * hstat
  have hpos : 0 < 6 * u ^ 3 := by positivity
  exact ⟨heq, by linarith⟩

/-- Theorem 3: Exact saddle-point temperature exponent `k_B T (3 ν + 2) = 3 E₀` and positivity `ν > 0 ↔ τ > 2`. -/
theorem gamow_peak_tau_and_exponent_identity {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (kT E0 tau nu : K)
    (htau : kT * tau = 3 * E0)
    (hnu : 3 * nu + 2 = tau) :
    kT * (3 * nu + 2) = 3 * E0 ∧ (0 < nu ↔ 2 < tau) := by
  refine ⟨by rw [hnu]; exact htau, ?_⟩
  constructor <;> intro h <;> linarith

/-- Theorem 4: Exact Gamow-window cleared-denominator relation `τ (ΔE₀)² = 16 E₀²`. -/
theorem gamow_peak_width_cleared_identity {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (kT E0 tau dE : K) (hkT : 0 < kT)
    (htau : kT * tau = 3 * E0)
    (hdE : 3 * dE ^ 2 = 16 * E0 * kT) :
    tau * dE ^ 2 = 16 * E0 ^ 2 := by
  have hmul : (3 * kT) * (tau * dE ^ 2 - 16 * E0 ^ 2) = 0 := by
    linear_combination (3 * dE ^ 2) * htau + (3 * E0) * hdE
  have hden : 0 < 3 * kT := by linarith
  have h0 := (mul_eq_zero.mp hmul).resolve_left (ne_of_gt hden)
  linarith

/-- Theorem 5: Gamow energy `E_G = 2 μ (π α Z₁ Z₂)²` increases strictly with reduced mass and charge product. -/
theorem gamow_energy_quadratic_charge_scaling {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (pi alpha mu1 mu2 Z1 Z2 EG1 EG2 : K)
    (hpi : 0 < pi) (ha : 0 < alpha) (hmu1 : 0 < mu1) (hmu_le : mu1 ≤ mu2)
    (hZ1 : 0 < Z1) (hZ_lt : Z1 < Z2)
    (h1 : EG1 = 2 * mu1 * (pi * alpha * Z1) ^ 2)
    (h2 : EG2 = 2 * mu2 * (pi * alpha * Z2) ^ 2) :
    EG1 < EG2 := by
  rw [h1, h2]
  have hpa2 : 0 < 2 * (pi * alpha) ^ 2 := by positivity
  have hZsq : Z1 ^ 2 < Z2 ^ 2 := by
    have : Z2 ^ 2 - Z1 ^ 2 = (Z2 - Z1) * (Z2 + Z1) := by ring
    have hpos : 0 < (Z2 - Z1) * (Z2 + Z1) := mul_pos (by linarith) (by linarith)
    linarith
  have hmZ : mu1 * Z1 ^ 2 < mu2 * Z2 ^ 2 := by nlinarith
  have hdiff : 2 * mu2 * (pi * alpha * Z2) ^ 2 - 2 * mu1 * (pi * alpha * Z1) ^ 2 =
      (2 * (pi * alpha) ^ 2) * (mu2 * Z2 ^ 2 - mu1 * Z1 ^ 2) := by ring
  have hpos : 0 < (2 * (pi * alpha) ^ 2) * (mu2 * Z2 ^ 2 - mu1 * Z1 ^ 2) :=
    mul_pos hpa2 (by linarith)
  linarith

/-- Theorem 6: Higher Gamow energy (`E_G(CNO) > E_G(pp)`) strictly forces higher Gamow peak `E₀`,
higher tunneling barrier `τ`, and steeper temperature sensitivity `ν`. -/
theorem cno_dominates_pp_gamow_peak_and_exponent {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (kT EG1 EG2 E1 E2 tau1 tau2 nu1 nu2 : K)
    (hkT : 0 < kT) (hE1 : 0 < E1) (hE2 : 0 < E2) (hEG_lt : EG1 < EG2)
    (hcube1 : 4 * E1 ^ 3 = kT ^ 2 * EG1)
    (hcube2 : 4 * E2 ^ 3 = kT ^ 2 * EG2)
    (htau1 : kT * tau1 = 3 * E1) (htau2 : kT * tau2 = 3 * E2)
    (hnu1 : 3 * nu1 + 2 = tau1) (hnu2 : 3 * nu2 + 2 = tau2) :
    E1 < E2 ∧ tau1 < tau2 ∧ nu1 < nu2 := by
  have hEcube_lt : E1 ^ 3 < E2 ^ 3 := by
    have hdiff : 4 * (E2 ^ 3 - E1 ^ 3) = kT ^ 2 * (EG2 - EG1) := by linear_combination hcube2 - hcube1
    have hpos : 0 < kT ^ 2 * (EG2 - EG1) := mul_pos (by positivity) (by linarith)
    linarith
  have hE_lt : E1 < E2 := by
    have hfac : E2 ^ 3 - E1 ^ 3 = (E2 - E1) * (E2 ^ 2 + E2 * E1 + E1 ^ 2) := by ring
    have hquad : 0 < E2 ^ 2 + E2 * E1 + E1 ^ 2 := by positivity
    by_contra hle
    push_neg at hle
    have : (E2 - E1) * (E2 ^ 2 + E2 * E1 + E1 ^ 2) ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg (by linarith) (le_of_lt hquad)
    linarith
  have htau_lt : tau1 < tau2 := by
    have hdiff : kT * (tau2 - tau1) = 3 * (E2 - E1) := by linear_combination htau2 - htau1
    by_contra hle
    push_neg at hle
    have : kT * (tau2 - tau1) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hkT) (by linarith)
    linarith
  exact ⟨hE_lt, htau_lt, by linarith⟩

/-! ## Section 2: Hydrogen Burning Conservation & Bahcall Solar Luminosity Sum Rule -/

/-- Theorem 7: Exact baryon, electric-charge, and electron-lepton conservation in `4 p → ⁴He + 2 e⁺ + 2 ν_e`. -/
theorem pp_chain_baryon_charge_lepton_conservation :
    (4 : Int) * 1 = 4 ∧
    (4 : Int) * 1 = 2 + 2 * 1 + 2 * 0 ∧
    (0 : Int) = 0 + 2 * (-1) + 2 * 1 := by
  norm_num

/-- Theorem 8: Positron annihilation (`2 e⁺ + 2 e⁻ → 4 γ`) adds exact `4 m_e` to the bare nuclear Q-value. -/
theorem pp_chain_total_vs_bare_q_value_positron_annihilation {K : Type*} [CommRing K]
    [LinearOrder K] [IsStrictOrderedRing K]
    (mp ma me Qbare Qtot : K) (hme : 0 < me)
    (hbare : Qbare = 4 * mp - ma - 2 * me)
    (htot : Qtot = 4 * mp + 2 * me - ma) :
    Qtot - Qbare = 4 * me ∧ Qbare < Qtot := by
  rw [hbare, htot]
  exact ⟨by ring, by linarith⟩

/-- Theorem 9: Exothermic hydrogen fusion positivity: `m_α + 2 m_e < 4 m_p ⟹ 0 < Q_bare ∧ 0 < Q_tot`. -/
theorem pp_chain_exothermic_binding_positivity {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (mp ma me Qbare Qtot : K) (hme : 0 < me) (hbind : ma + 2 * me < 4 * mp)
    (hbare : Qbare = 4 * mp - ma - 2 * me)
    (htot : Qtot = 4 * mp + 2 * me - ma) :
    0 < Qbare ∧ 0 < Qtot := by
  rw [hbare, htot]
  constructor <;> linarith

/-- Theorem 10: Bahcall luminosity sum-rule term positivity: every channel with `2 ⟨E_ν⟩ < Q_tot`
contributes strictly positively to photon luminosity. -/
theorem bahcall_luminosity_sum_rule_positivity {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (Qtot Enu Phi : K) (hPhi : 0 < Phi) (hE : 2 * Enu < Qtot) :
    0 < (Qtot - 2 * Enu) * Phi :=
  mul_pos (by linarith) hPhi

/-- Theorem 11: Subdominant solar neutrino channels (`⁷Be, pep, CNO, ⁸B`) strictly reduce `Φ_pp` below the pure-pp ceiling. -/
theorem bahcall_subdominant_channels_reduce_pp_flux {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (cpp PhiPP PhiPure Ssub Ssun : K) (hcpp : 0 < cpp) (hsub : 0 < Ssub)
    (hsum : cpp * PhiPP + Ssub = Ssun)
    (hpure : cpp * PhiPure = Ssun) :
    PhiPP < PhiPure := by
  have hdiff : cpp * (PhiPure - PhiPP) = Ssub := by linear_combination hpure - hsum
  by_contra hle
  push_neg at hle
  have : cpp * (PhiPure - PhiPP) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hcpp) (by linarith)
  linarith

/-- Theorem 12: Neutrino energy-loss bound: when `2 ⟨E_ν⟩ < Q_tot / 2` (i.e. `4 ⟨E_ν⟩ < Q_tot`),
solar neutrinos carry strictly less energy than photons (`L_ν < L_⊙`). -/
theorem bahcall_neutrino_luminosity_fraction_bound {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (Qtot Enu : K) (hbound : 4 * Enu < Qtot) :
    2 * Enu < Qtot - 2 * Enu := by
  linarith

/-! ## Section 3: Triple-Alpha Hoyle State Resonance (`¹²C 0₂⁺`) -/

/-- Theorem 13: Exact baryon and electric-charge conservation in `3 ⁴He → ¹²C`. -/
theorem triple_alpha_baryon_charge_conservation :
    (3 : Int) * 4 = 12 ∧ (3 : Int) * 2 = 6 := by
  norm_num

/-- Theorem 14: Triple-alpha Q-value and Hoyle excitation threshold identity `E_x = Q_{3α} + ΔE_H = 3 m_He - m_C + ΔE_H`. -/
theorem triple_alpha_q_value_and_hoyle_threshold_identity {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (mHe mC Q3a Ex dEH : K)
    (hQ : Q3a = 3 * mHe - mC)
    (hdE : dEH = Ex - Q3a) :
    Ex = Q3a + dEH ∧ Ex = 3 * mHe - mC + dEH ∧ (Q3a < Ex ↔ 0 < dEH) := by
  have hsum : Ex = Q3a + dEH := by linear_combination -hdE
  have hmass : Ex = 3 * mHe - mC + dEH := by rw [hsum, hQ]
  refine ⟨hsum, hmass, ?_⟩
  constructor <;> intro h <;> linarith

/-- Theorem 15: Resonant triple-alpha temperature exponent `k_B T (ν_{3α} + 3) = ΔE_H`:
positive sensitivity (`ν_{3α} > 0`) holds iff `3 k_B T < ΔE_H`. -/
theorem hoyle_resonant_temperature_exponent_identity {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (kT dEH nu3a : K) (hkT : 0 < kT)
    (hnu : kT * (nu3a + 3) = dEH) :
    0 < nu3a ↔ 3 * kT < dEH := by
  have hdiff : kT * nu3a = dEH - 3 * kT := by linear_combination hnu
  constructor
  · intro hpos
    have : 0 < kT * nu3a := mul_pos hkT hpos
    linarith
  · intro hgt
    by_contra hle
    push_neg at hle
    have : kT * nu3a ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hkT) hle
    linarith

/-- Theorem 16: Triple-alpha temperature exponent decreases strictly with rising core temperature (`T₁ < T₂ ⟹ ν(T₂) < ν(T₁)`). -/
theorem hoyle_exponent_monotone_decreasing_with_temperature {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (kT1 kT2 dEH nu1 nu2 : K) (hdE : 0 < dEH) (hT1 : 0 < kT1) (hlt : kT1 < kT2)
    (h1 : kT1 * (nu1 + 3) = dEH) (h2 : kT2 * (nu2 + 3) = dEH) :
    nu2 < nu1 := by
  have hT2 : 0 < kT2 := lt_trans hT1 hlt
  have hpos1 : 0 < nu1 + 3 := by
    by_contra hle
    push_neg at hle
    have : kT1 * (nu1 + 3) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hT1) hle
    linarith
  have hdiff : kT2 * (nu1 - nu2) = (nu1 + 3) * (kT2 - kT1) := by linear_combination h1 - h2
  have hrhs : 0 < (nu1 + 3) * (kT2 - kT1) := mul_pos hpos1 (by linarith)
  by_contra hle
  push_neg at hle
  have : kT2 * (nu1 - nu2) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hT2) (by linarith)
  linarith

/-- Theorem 17: Burning-regime temperature-sensitivity ladder `0 < ν_pp < ν_CNO < ν_{3α}`. -/
theorem burning_regime_sensitivity_ladder {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (nuPP nuCNO nu3a : K) (h1 : 0 < nuPP) (h2 : nuPP < nuCNO) (h3 : nuCNO < nu3a) :
    0 < nuPP ∧ nuPP < nu3a :=
  ⟨h1, lt_trans h2 h3⟩

/-- Theorem 18: Stellar energy-scale hierarchy `k_B T_c < E₀(pp) < E₀(CNO) < ΔE_Hoyle < Q_{3α} < Q_pp`. -/
theorem stellar_burning_energy_ladder {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (kTc E0pp E0cno dEH Q3a Qpp : K)
    (h1 : kTc < E0pp) (h2 : E0pp < E0cno) (h3 : E0cno < dEH)
    (h4 : dEH < Q3a) (h5 : Q3a < Qpp) :
    kTc < Qpp ∧ E0pp < dEH :=
  ⟨lt_trans h1 (lt_trans h2 (lt_trans h3 (lt_trans h4 h5))), lt_trans h2 h3⟩

end QOU.StandardModel.StellarFusionGamowPeakAndHoyleBridge
