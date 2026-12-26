import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

/-!
# Wave-16: Cosmological Thermal Freeze-Out, Lee–Weinberg & Griest–Kamionkowski Bounds, and Strong-CP vs Axion Benchmark

Pure Stage-T2 `[CommRing R]` / `[IsStrictOrderedRing K]` algebraic certification of:
1. Cowsik–McClelland active-neutrino closure limit and active-neutrino dark-matter subdominance,
2. Thermal freeze-out inverse cross-section scaling (`Ω h² · ⟨σv⟩ = const`),
3. Lee–Weinberg (1977) lower mass bound & modern Planck vs 1977 closure scaling,
4. Griest–Kamionkowski (1990) s-wave partial-wave unitarity ceiling & Dirac/Majorana √2 splitting,
5. The exact `Ω_c h²`-independent Lee–Weinberg × Griest–Kamionkowski geometric-mean identity
   `m_LW² · m_GK² · G_F² · N_A = 2 π U` and thermal-window sandwich `m_LW < m_GK`,
6. Exact Weinberg–Wilczek AM–GM chiral bound `m_a f_a < (1/2) f_π m_π` for `m_u ≠ m_d`,
   isospin symmetry, inverse `f_a` scaling, neutral-current channel positivity, and QOU's
   structural Strong-CP `θ̄_tree = 0` clearance (`#18962`).

All 18 theorems are proved over arbitrary commutative or strictly ordered rings
(zero `sorry`, zero custom axioms, zero floating-point approximations).
-/

namespace QOU.StandardModel.ThermalFreezeOutAndStrongCPCosmologyBridge

/-! ## Section 1: Cowsik–McClelland Active-Neutrino Closure Limit -/

/-- Theorem 1: Exact Cowsik–McClelland active-neutrino dark-matter fraction identity
`Ω_ν · Σm_ν^closure = Ω_c · Σm_ν`. -/
theorem cowsik_mcclelland_closure_ratio_exact {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (mConv OmNu OmC Snu Scl : K) (hm : 0 < mConv)
    (hnu : mConv * OmNu = Snu)
    (hcl : mConv * OmC = Scl) :
    OmNu * Scl = OmC * Snu := by
  have hmul : mConv * (OmNu * Scl - OmC * Snu) = 0 := by
    linear_combination Scl * hnu - Snu * hcl
  have hzero : OmNu * Scl - OmC * Snu = 0 :=
    (mul_eq_zero.mp hmul).resolve_left (ne_of_gt hm)
  linarith

/-- Theorem 2: Active neutrinos are strictly subdominant to CDM whenever `Σm_ν < Σm_ν^closure`. -/
theorem active_neutrinos_subdominant_to_cdm {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (mConv OmNu OmC Snu Scl : K) (hm : 0 < mConv) (hlt : Snu < Scl)
    (hnu : mConv * OmNu = Snu)
    (hcl : mConv * OmC = Scl) :
    OmNu < OmC := by
  have hdiff : mConv * (OmC - OmNu) = Scl - Snu := by linear_combination hcl - hnu
  have hpos : 0 < mConv * (OmC - OmNu) := by linarith
  by_contra hle
  push_neg at hle
  have : mConv * (OmC - OmNu) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hm) (by linarith)
  linarith

/-! ## Section 2: Thermal Relic Freeze-Out Inverse Cross-Section Scaling -/

/-- Theorem 3: Exact inverse cross-section scaling `Ω h² · ⟨σv⟩ = C`: smaller annihilation cross
section strictly increases the thermal relic abundance. -/
theorem thermal_relic_inverse_cross_section_exact {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (Om1 Om2 sv1 sv2 C : K) (hC : 0 < C) (hsv1 : 0 < sv1) (hsv2 : 0 < sv2)
    (h1 : Om1 * sv1 = C) (h2 : Om2 * sv2 = C) (hlt : sv1 < sv2) :
    Om1 * sv1 = Om2 * sv2 ∧ Om2 < Om1 := by
  have heq : Om1 * sv1 = Om2 * sv2 := by rw [h1, h2]
  have hOm1_pos : 0 < Om1 := by
    by_contra hle
    push_neg at hle
    have : Om1 * sv1 ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hle (le_of_lt hsv1)
    linarith
  have hprod : sv2 * (Om1 - Om2) = Om1 * (sv2 - sv1) := by linear_combination heq
  have hrhs : 0 < Om1 * (sv2 - sv1) := mul_pos hOm1_pos (by linarith)
  have hlt_om : Om2 < Om1 := by
    by_contra hle
    push_neg at hle
    have : sv2 * (Om1 - Om2) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hsv2) (by linarith)
    linarith
  exact ⟨heq, hlt_om⟩

/-- Theorem 4: Dirac relic abundance (`χ + χ̄`) strictly doubles self-conjugate Majorana abundance. -/
theorem dirac_double_relic_density_of_self_conjugate {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (OmS OmD : K) (hpos : 0 < OmS) (hD : OmD = 2 * OmS) :
    OmS < OmD := by
  linarith

/-! ## Section 3: Lee–Weinberg (1977) Lower Mass Bound -/

/-- Theorem 5: Weak-scale s-channel Z annihilation scales quadratically in mass: `m₁ < m₂ ⟹ ⟨σv⟩₁ < ⟨σv⟩₂`. -/
theorem lee_weinberg_cross_section_quadratic_scaling {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (pi GF NA m1 m2 sv1 sv2 : K)
    (hpi : 0 < pi) (hGF : 0 < GF) (hNA : 0 < NA) (hm1 : 0 < m1) (hlt : m1 < m2)
    (h1 : 2 * pi * sv1 = GF ^ 2 * m1 ^ 2 * NA)
    (h2 : 2 * pi * sv2 = GF ^ 2 * m2 ^ 2 * NA) :
    sv1 < sv2 := by
  have hden : 0 < 2 * pi := by linarith
  have hfac : 0 < GF ^ 2 * NA := by positivity
  have hmsq : 0 < (m2 - m1) * (m2 + m1) := mul_pos (by linarith) (by linarith)
  have hdiff : 2 * pi * (sv2 - sv1) = (GF ^ 2 * NA) * ((m2 - m1) * (m2 + m1)) := by
    linear_combination h2 - h1
  have hpos : 0 < 2 * pi * (sv2 - sv1) := by
    rw [hdiff]
    exact mul_pos hfac hmsq
  by_contra hle
  push_neg at hle
  have : 2 * pi * (sv2 - sv1) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) (by linarith)
  linarith

/-- Theorem 6: Lee–Weinberg lower mass bound: any heavy neutrino with `0 < m < m_LW` strictly overcloses CDM (`Ω > Ω_c`). -/
theorem lee_weinberg_lower_mass_bound_monotonicity {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (pi GF NA m mLW sv svLW Om OmC C : K)
    (hpi : 0 < pi) (hGF : 0 < GF) (hNA : 0 < NA) (hC : 0 < C)
    (hm : 0 < m) (hlt : m < mLW)
    (hsv : 2 * pi * sv = GF ^ 2 * m ^ 2 * NA)
    (hsvLW : 2 * pi * svLW = GF ^ 2 * mLW ^ 2 * NA)
    (hOm : Om * sv = C) (hOmC : OmC * svLW = C) :
    OmC < Om := by
  have hsv_pos : 0 < sv := by
    have hnum : 0 < GF ^ 2 * m ^ 2 * NA := by positivity
    by_contra hle
    push_neg at hle
    have : 2 * pi * sv ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by linarith) hle
    linarith
  have hsv_lt : sv < svLW :=
    lee_weinberg_cross_section_quadratic_scaling pi GF NA m mLW sv svLW hpi hGF hNA hm hlt hsv hsvLW
  have hsvLW_pos : 0 < svLW := lt_trans hsv_pos hsv_lt
  exact (thermal_relic_inverse_cross_section_exact Om OmC sv svLW C hC hsv_pos hsvLW_pos hOm hOmC hsv_lt).2

/-- Theorem 7: Tightening from 1977 closure (`Ω = 1`) to Planck 2018 CDM (`Ω_c = 0.12 < 1`)
strictly raises the Lee–Weinberg lower mass bound (`m_LW^1977 < m_LW^Planck`). -/
theorem lee_weinberg_closure_vs_planck_scaling {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (mCl mP OmC OmCl : K)
    (hmCl : 0 < mCl) (hmP : 0 < mP) (hOmC : 0 < OmC) (hlt : OmC < OmCl)
    (hrel : mP ^ 2 * OmC = mCl ^ 2 * OmCl) :
    mCl < mP := by
  have hdiff : OmC * ((mP - mCl) * (mP + mCl)) = mCl ^ 2 * (OmCl - OmC) := by
    linear_combination hrel
  have hrhs : 0 < mCl ^ 2 * (OmCl - OmC) := mul_pos (by positivity) (by linarith)
  by_contra hle
  push_neg at hle
  have h1 : (mP - mCl) * (mP + mCl) ≤ 0 := mul_nonpos_of_nonpos_of_nonneg (by linarith) (by linarith)
  have h2 : OmC * ((mP - mCl) * (mP + mCl)) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hOmC) h1
  linarith

/-! ## Section 4: Griest–Kamionkowski (1990) Partial-Wave Unitarity Ceiling -/

/-- Theorem 8: Partial-wave unitarity bound `m² ⟨σv⟩_max = U` scales inversely as `m²`:
heavier particles have strictly smaller maximum s-wave annihilation cross section. -/
theorem griest_kamionkowski_unitarity_inverse_quadratic_scaling {K : Type*} [CommRing K]
    [LinearOrder K] [IsStrictOrderedRing K]
    (m1 m2 sv1 sv2 U : K)
    (hU : 0 < U) (hm1 : 0 < m1) (hlt : m1 < m2)
    (h1 : m1 ^ 2 * sv1 = U) (h2 : m2 ^ 2 * sv2 = U) :
    sv2 < sv1 := by
  have hm2 : 0 < m2 := lt_trans hm1 hlt
  have hsv1_pos : 0 < sv1 := by
    by_contra hle
    push_neg at hle
    have : m1 ^ 2 * sv1 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by positivity) hle
    linarith
  have hdiff : m2 ^ 2 * (sv1 - sv2) = sv1 * ((m2 - m1) * (m2 + m1)) := by
    linear_combination h1 - h2
  have hrhs : 0 < sv1 * ((m2 - m1) * (m2 + m1)) :=
    mul_pos hsv1_pos (mul_pos (by linarith) (by linarith))
  by_contra hle
  push_neg at hle
  have : m2 ^ 2 * (sv1 - sv2) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by positivity) (by linarith)
  linarith

/-- Theorem 9: Griest–Kamionkowski upper mass ceiling: any thermal s-wave WIMP with `m > m_GK`
strictly overcloses CDM (`Ω > Ω_c`). -/
theorem griest_kamionkowski_upper_mass_bound_overclosure {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (mGK m svGK sv U OmGK Om C : K)
    (hU : 0 < U) (hC : 0 < C) (hmGK : 0 < mGK) (hlt : mGK < m)
    (h1 : mGK ^ 2 * svGK = U) (h2 : m ^ 2 * sv = U)
    (hOmGK : OmGK * svGK = C) (hOm : Om * sv = C) :
    OmGK < Om := by
  have hm : 0 < m := lt_trans hmGK hlt
  have hsv_pos : 0 < sv := by
    by_contra hle
    push_neg at hle
    have : m ^ 2 * sv ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by positivity) hle
    linarith
  have hsv_lt : sv < svGK :=
    griest_kamionkowski_unitarity_inverse_quadratic_scaling mGK m svGK sv U hU hmGK hlt h1 h2
  have hsvGK_pos : 0 < svGK := lt_trans hsv_pos hsv_lt
  exact (thermal_relic_inverse_cross_section_exact Om OmGK sv svGK C hC hsv_pos hsvGK_pos hOm hOmGK hsv_lt).2

/-- Theorem 10: Exact `√2` splitting between Majorana (self-conjugate) and Dirac (`χ + χ̄`)
Griest–Kamionkowski unitarity ceilings (`m_M² = 2 m_D²`, `m_D < m_M`). -/
theorem griest_kamionkowski_dirac_below_majorana {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (mM mD svS U : K)
    (hsv : 0 < svS) (hmM : 0 < mM) (hmD : 0 < mD)
    (hM : mM ^ 2 * svS = U) (hD : mD ^ 2 * (2 * svS) = U) :
    mM ^ 2 = 2 * mD ^ 2 ∧ mD < mM := by
  have hmul : svS * (mM ^ 2 - 2 * mD ^ 2) = 0 := by linear_combination hM - hD
  have hsq : mM ^ 2 = 2 * mD ^ 2 := by
    have h0 := (mul_eq_zero.mp hmul).resolve_left (ne_of_gt hsv)
    linarith
  have hlt : mD < mM := by
    have hpos : 0 < mD ^ 2 := by positivity
    have hdiff : (mM - mD) * (mM + mD) = mD ^ 2 := by linarith
    by_contra hle
    push_neg at hle
    have : (mM - mD) * (mM + mD) ≤ 0 := mul_nonpos_of_nonpos_of_nonneg (by linarith) (by linarith)
    linarith
  exact ⟨hsq, hlt⟩

/-- Theorem 11: Exact `Ω_c h²`-independent Lee–Weinberg × Griest–Kamionkowski geometric-mean
identity `m_LW² · m_GK² · G_F² · N_A = 2 π U` and thermal-window sandwich `m_LW < m_GK`. -/
theorem thermal_wimp_window_nonempty_sandwich {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (pi GF NA U svTh mLW mGK : K)
    (hGF : 0 < GF) (hNA : 0 < NA) (hsv : 0 < svTh) (hmLW : 0 < mLW) (hmGK : 0 < mGK)
    (hLW : 2 * pi * svTh = GF ^ 2 * mLW ^ 2 * NA)
    (hGK : mGK ^ 2 * svTh = U)
    (hwin : 2 * pi * svTh ^ 2 < GF ^ 2 * NA * U) :
    mLW ^ 2 * mGK ^ 2 * GF ^ 2 * NA = 2 * pi * U ∧ mLW < mGK := by
  have hmul : svTh * (mLW ^ 2 * mGK ^ 2 * GF ^ 2 * NA - 2 * pi * U) = 0 := by
    linear_combination -mGK ^ 2 * svTh * hLW + 2 * pi * svTh * hGK
  have hgeom : mLW ^ 2 * mGK ^ 2 * GF ^ 2 * NA = 2 * pi * U := by
    have h0 := (mul_eq_zero.mp hmul).resolve_left (ne_of_gt hsv)
    linarith
  have hfac : 0 < GF ^ 2 * NA * svTh := by positivity
  have hdiff : (GF ^ 2 * NA * svTh) * ((mGK - mLW) * (mGK + mLW)) =
      GF ^ 2 * NA * U - 2 * pi * svTh ^ 2 := by
    linear_combination GF ^ 2 * NA * hGK + svTh * hLW
  have hpos : 0 < (GF ^ 2 * NA * svTh) * ((mGK - mLW) * (mGK + mLW)) := by linarith
  have hlt : mLW < mGK := by
    by_contra hle
    push_neg at hle
    have h1 : (mGK - mLW) * (mGK + mLW) ≤ 0 := mul_nonpos_of_nonpos_of_nonneg (by linarith) (by linarith)
    have h2 : (GF ^ 2 * NA * svTh) * ((mGK - mLW) * (mGK + mLW)) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hfac) h1
    linarith
  exact ⟨hgeom, hlt⟩

/-! ## Section 5: Weinberg–Wilczek Chiral Axion Benchmark & Strong-CP Clearance -/

/-- Theorem 12: Exact AM–GM polynomial defect `(m_u + m_d)² - 4 m_u m_d = (m_u - m_d)²`. -/
theorem weinberg_wilczek_am_gm_identity {R : Type*} [CommRing R] (mu md : R) :
    (mu + md) ^ 2 - 4 * mu * md = (mu - md) ^ 2 := by
  ring

/-- Theorem 13: Strict Weinberg–Wilczek half-pion bound `4 (m_a f_a)² < (f_π m_π)²` whenever `m_u ≠ m_d`. -/
theorem weinberg_wilczek_strict_half_bound {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (mu md fpi mpi ma fa : K)
    (hmu : 0 < mu) (hmd : 0 < md) (hne : mu ≠ md) (hpm : 0 < fpi * mpi)
    (hWW : (mu + md) ^ 2 * (ma * fa) ^ 2 = mu * md * (fpi * mpi) ^ 2) :
    4 * (ma * fa) ^ 2 < (fpi * mpi) ^ 2 := by
  have hsum2 : 0 < (mu + md) ^ 2 := by positivity
  have hdiff_ne : mu - md ≠ 0 := sub_ne_zero.mpr hne
  have hsq_pos : 0 < (mu - md) ^ 2 := sq_pos_of_ne_zero hdiff_ne
  have hpm2 : 0 < (fpi * mpi) ^ 2 := by positivity
  have hident : (mu + md) ^ 2 * ((fpi * mpi) ^ 2 - 4 * (ma * fa) ^ 2) =
      (mu - md) ^ 2 * (fpi * mpi) ^ 2 := by
    linear_combination -4 * hWW
  have hpos : 0 < (mu + md) ^ 2 * ((fpi * mpi) ^ 2 - 4 * (ma * fa) ^ 2) := by
    rw [hident]
    exact mul_pos hsq_pos hpm2
  by_contra hle
  push_neg at hle
  have : (mu + md) ^ 2 * ((fpi * mpi) ^ 2 - 4 * (ma * fa) ^ 2) ≤ 0 :=
    mul_nonpos_of_nonneg_of_nonpos (le_of_lt hsum2) (by linarith)
  linarith

/-- Theorem 14: Exact isospin exchange symmetry (`m_u ↔ m_d`) of the Weinberg–Wilczek factor. -/
theorem weinberg_wilczek_isospin_symmetry {R : Type*} [CommRing R] (mu md : R) :
    mu * md * (md + mu) ^ 2 = md * mu * (mu + md) ^ 2 := by
  ring

/-- Theorem 15: Cleared-denominator equivalence between `(m_u, m_d)` and mass-ratio `z = m_u / m_d`. -/
theorem weinberg_wilczek_ratio_form_equivalence {R : Type*} [CommRing R] (mu md z : R)
    (hz : mu = z * md) :
    mu * md * (1 + z) ^ 2 = z * (mu + md) ^ 2 := by
  rw [hz]
  ring

/-- Theorem 16: Inverse Peccei–Quinn scale monotonicity `m_a f_a = C_a ⟹ (f_{a,1} < f_{a,2} ⟹ m_{a,2} < m_{a,1})`. -/
theorem weinberg_wilczek_axion_mass_inverse_fa_scaling {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (ma1 ma2 fa1 fa2 Ca : K) (hCa : 0 < Ca) (hfa1 : 0 < fa1) (hfa2 : 0 < fa2)
    (h1 : ma1 * fa1 = Ca) (h2 : ma2 * fa2 = Ca) (hlt : fa1 < fa2) :
    ma2 < ma1 :=
  (thermal_relic_inverse_cross_section_exact ma1 ma2 fa1 fa2 Ca hCa hfa1 hfa2 h1 h2 hlt).2

/-- Theorem 17: Neutral-current Z-boson annihilation channel positivity (`c_V² + c_A² > 0` for any weak isodoublet fermion with `c_A ≠ 0`). -/
theorem neutral_current_annihilation_channel_positivity {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (cV cA : K) (hcA : cA ≠ 0) :
    0 < cV ^ 2 + cA ^ 2 := by
  have h1 : 0 ≤ cV ^ 2 := sq_nonneg cV
  have h2 : 0 < cA ^ 2 := sq_pos_of_ne_zero hcA
  linarith

/-- Theorem 18: Structural Strong-CP clearance (`#18962`): when `θ̄_tree = 0` and radiative
Ellis–Gaillard leakage satisfies `0 < θ̄_rad < θ̄_nEDM`, the total `θ̄` remains strictly below the nEDM bound. -/
theorem strong_cp_tree_zero_preserves_nedm_clearance {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (thetaTree thetaRad thetaBound : K)
    (htree : thetaTree = 0) (hrad_lt : thetaRad < thetaBound) :
    thetaTree + thetaRad < thetaBound := by
  rw [htree, zero_add]
  exact hrad_lt

end QOU.StandardModel.ThermalFreezeOutAndStrongCPCosmologyBridge
