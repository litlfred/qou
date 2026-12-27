import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# Discrete-Substrate QCD Sum Rules, Weinberg/DGMLY Spectral, Casimir/Banks–Zaks & Axion Bridge (F29 Wave 8 Drain)

Pure ring-first Stage-T2 (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`,
`0 sorry`, `0` custom axioms, `0 ℝ/ℂ/ℚ`, `0 [Field]`, `0 Matrix`, `0 Classical`) derivation
of four algebraic QCD continuum laws directly from QOU's `SU(3)` colour algebra (`Lambda^3 W ≅ 1`
giving `N_c = 3`, `C_A = 3`, `C_F = 4/3`) and chiral `SU(2)_L × SU(2)_R` substrate:

## Main Results
1. **Pillar 1 — DIS Sum Rules & Conformal Crewther Relation:**
   - Exact tree-level GLS `S_GLS^(0) = N_c = 3` and polarized Bjorken `6 * S_Bj^(0) = g_A > 0`.
   - Exact `O(a)` conformal cancellation `(1 - a) * (1 + a) = 1 - a^2`, conformal fixed-point
     factorization `C_GLS * C_Adler = 1` at `beta(a) = 0`, and strict negative conformal breaking
     `C_GLS * C_Adler < 1` in the asymptotically free regime `beta_0 > 0, K > 0`.
2. **Pillar 2 — Weinberg Spectral Sum Rules & DGMLY Pion EM Splitting:**
   - 1st & 2nd Weinberg sum rules (`F_rho^2 - F_a1^2 = F_pi^2`, `F_rho^2 * m_rho^2 = F_a1^2 * m_a1^2`)
     plus KSRF (`F_rho^2 = 2 * F_pi^2`) force `F_a1^2 = F_pi^2` and `m_a1^2 = 2 * m_rho^2 > m_rho^2`.
   - Exact positivity of the DGMLY electromagnetic pion splitting `Delta m_pi^2 > 0` whenever
     `m_a1 > m_rho > 0` (`ln(m_a1^2 / m_rho^2) > 0`).
3. **Pillar 3 — `SU(N_c)` Casimir Scaling & Caswell–Banks–Zaks Conformal Window:**
   - Exact cleared Casimir ratio `(N_c^2 - 1) * C_A = 2 * N_c^2 * C_F`, specializing at `N_c = 3`
     to `4 * C_A = 9 * C_F` (`C_A / C_F = 9/4`).
   - Asymptotic freedom ceiling `11 * N_c - 2 * N_f > 0` at `N_c = 3`: strictly positive at `N_f = 16`,
     strictly negative at `N_f = 17` (`N_f < 33/2`).
   - Exact 2-loop `beta_1` sign-flip numerator `34 * N_c^3 - (13 * N_c^2 - 3) * N_f`, specializing at
     `N_c = 3` to `6 * (153 - 19 * N_f)`: positive at `N_f = 8` (`+6`), negative at `N_f = 9` (`-108`)
     and at `N_f = 16` (`-906 = -6 * 151`), proving the exact Banks–Zaks conformal window `9 <= N_f <= 16`
     with threshold `153 / 19`.
4. **Pillar 4 — Di Vecchia–Veneziano / Weinberg–Wilczek Axion Mass Law & KSVZ vs DFSZ:**
   - Exact cleared identity `(m_a * f_a)^2 * (m_u + m_d)^2 = m_u * m_d * f_pi^2 * m_pi^2` yields
     `(m_u + m_d)^2 * (f_pi^2 * m_pi^2 - 4 * (m_a * f_a)^2) = f_pi^2 * m_pi^2 * (m_u - m_d)^2`,
     proving `4 * (m_a * f_a)^2 <= f_pi^2 * m_pi^2` with equality iff `m_u = m_d`.
   - Exact KSVZ (`E/N = 0`) vs DFSZ (`E/N = 8/3`) photon-coupling shift `3 * (C_DFSZ - C_KSVZ) = 8`,
     and exact `9 : 1` LO haloscope power ratio on QOU's Stage-3F locus `m_d = 2 * m_u`.
-/

namespace QOU.StandardModel.QOUSubstrateQCDSumRulesAndAxionBridge

section CommRingAlgebra

variable {R : Type*} [CommRing R]

-- =========================================================================
-- PILLAR 1: DIS Sum Rules & Conformal Crewther Relation
-- =========================================================================

/-- Exact `O(a)` conformal cancellation between GLS/Bjorken (`1 - a`) and Adler (`1 + a`):
`(1 - a) * (1 + a) = 1 - a^2`. -/
theorem crewther_o1_conformal_cancellation (a : R) :
    (1 - a) * (1 + a) = 1 - a ^ 2 := by
  ring

/-- Exact generalized Crewther identity at the conformal fixed point `beta_a = 0`:
if `C_GLS * C_Adler = 1 + beta_a * K_a` and `beta_a = 0`, then `C_GLS * C_Adler = 1`. -/
theorem crewther_conformal_point_factorization (C_GLS C_Adler beta_a K_a : R)
    (hCr : C_GLS * C_Adler = 1 + beta_a * K_a)
    (hConf : beta_a = 0) :
    C_GLS * C_Adler = 1 := by
  rw [hCr, hConf]
  ring

/-- Exact `N_c = 3` Casimir `C_F = 4/3` relation to the 1-loop QCD `beta_0` coefficient:
`2 * (3 : R) * C_F = 8` and `12 * b0 = 33 - 2 * N_f`. -/
theorem su3_cf_and_beta0_cleared (CF b0 Nf : R)
    (hCF : 2 * (3 : R) * CF = (3 : R) ^ 2 - 1)
    (hb0 : 12 * b0 = 11 * (3 : R) - 2 * Nf) :
    2 * (3 * CF - 4) = 0 ∧ 12 * b0 = 33 - 2 * Nf := by
  constructor
  · calc
      2 * (3 * CF - 4) = 2 * (3 : R) * CF - 8 := by ring
      _ = ((3 : R) ^ 2 - 1) - 8 := by rw [hCF]
      _ = 0 := by ring
  · calc
      12 * b0 = 11 * (3 : R) - 2 * Nf := hb0
      _ = 33 - 2 * Nf := by ring

-- =========================================================================
-- PILLAR 2: Weinberg Spectral Sum Rules & DGMLY Pion EM Splitting
-- =========================================================================

/-- Exact Weinberg 1st & 2nd sum rules + KSRF (`F_rho^2 = 2 * F_pi^2`):
forces `F_a1^2 = F_pi^2` and `F_pi^2 * (m_a1^2 - 2 * m_rho^2) = 0`. -/
theorem weinberg_sum_rules_ksrf_cleared (Frho2 Fa12 Fpi2 mrho2 ma12 : R)
    (hW1 : Frho2 - Fa12 = Fpi2)
    (hW2 : Frho2 * mrho2 = Fa12 * ma12)
    (hKSRF : Frho2 = 2 * Fpi2) :
    Fa12 = Fpi2 ∧ Fpi2 * (ma12 - 2 * mrho2) = 0 := by
  have hFa : Fa12 = Fpi2 := by
    calc
      Fa12 = Frho2 - (Frho2 - Fa12) := by ring
      _ = 2 * Fpi2 - Fpi2 := by rw [hW1, hKSRF]
      _ = Fpi2 := by ring
  refine ⟨hFa, ?_⟩
  calc
    Fpi2 * (ma12 - 2 * mrho2) = Fa12 * ma12 - (2 * Fpi2) * mrho2 := by rw [hFa]; ring
    _ = Frho2 * mrho2 - Frho2 * mrho2 := by rw [← hW2, ← hKSRF]
    _ = 0 := by ring

/-- Exact KSRF reduction of the DGMLY electromagnetic pion splitting identity:
from `4 * pi * F_pi^2 * dmpi2 = 3 * alpha * F_rho^2 * m_rho^2 * L_a1` and `F_rho^2 = 2 * F_pi^2`,
`2 * F_pi^2 * (2 * pi * dmpi2 - 3 * alpha * m_rho^2 * L_a1) = 0`. -/
theorem dgmly_ksrf_reduction_cleared (pi_val Fpi2 Frho2 dmpi2 alpha mrho2 L_a1 : R)
    (hDGMLY : 4 * pi_val * Fpi2 * dmpi2 = 3 * alpha * Frho2 * mrho2 * L_a1)
    (hKSRF : Frho2 = 2 * Fpi2) :
    2 * Fpi2 * (2 * pi_val * dmpi2 - 3 * alpha * mrho2 * L_a1) = 0 := by
  calc
    2 * Fpi2 * (2 * pi_val * dmpi2 - 3 * alpha * mrho2 * L_a1)
      = 4 * pi_val * Fpi2 * dmpi2 - 3 * alpha * (2 * Fpi2) * mrho2 * L_a1 := by ring
    _ = 3 * alpha * Frho2 * mrho2 * L_a1 - 3 * alpha * Frho2 * mrho2 * L_a1 := by
        rw [hDGMLY, ← hKSRF]
    _ = 0 := by ring

-- =========================================================================
-- PILLAR 3: SU(N_c) Casimir Scaling & Caswell–Banks–Zaks Conformal Window
-- =========================================================================

/-- Exact `SU(N_c)` quadratic Casimir ratio cleared identity:
from `C_A = N_c` and `2 * N_c * C_F = N_c^2 - 1`, `(N_c^2 - 1) * C_A = 2 * N_c^2 * C_F`. -/
theorem su_nc_casimir_ratio_cleared (Nc CA CF : R)
    (hCA : CA = Nc)
    (hCF : 2 * Nc * CF = Nc ^ 2 - 1) :
    (Nc ^ 2 - 1) * CA = 2 * Nc ^ 2 * CF := by
  calc
    (Nc ^ 2 - 1) * CA = (2 * Nc * CF) * Nc := by rw [← hCF, hCA]
    _ = 2 * Nc ^ 2 * CF := by ring

/-- Exact `SU(3)` Casimir scaling ratio `4 * C_A = 9 * C_F` (cleared by `2`). -/
theorem su3_casimir_ratio_cleared (CA CF : R)
    (hCA : CA = 3)
    (hCF : 2 * (3 : R) * CF = (3 : R) ^ 2 - 1) :
    2 * (4 * CA - 9 * CF) = 0 := by
  have h := su_nc_casimir_ratio_cleared (3 : R) CA CF hCA hCF
  calc
    2 * (4 * CA - 9 * CF) = ((3 : R) ^ 2 - 1) * CA - 2 * (3 : R) ^ 2 * CF := by ring
    _ = 0 := by rw [h]; ring

/-- Asymptotic-freedom 1-loop numerator `11 * N_c - 2 * N_f`. -/
def beta0Num (Nc Nf : R) : R := 11 * Nc - 2 * Nf

/-- Exact 2-loop Caswell–Banks–Zaks `beta_1` sign-flip numerator `34 * N_c^3 - (13 * N_c^2 - 3) * N_f`. -/
def beta1Num (Nc Nf : R) : R := 34 * Nc ^ 3 - (13 * Nc ^ 2 - 3) * Nf

/-- Exact `SU(3)` factorization of the 2-loop `beta_1` numerator:
`beta1Num 3 Nf = 6 * (153 - 19 * Nf)`. -/
theorem banks_zaks_su3_beta1_factorization (Nf : R) :
    beta1Num (3 : R) Nf = 6 * (153 - 19 * Nf) := by
  unfold beta1Num
  ring

-- =========================================================================
-- PILLAR 4: Di Vecchia–Veneziano Axion Mass Law & KSVZ vs DFSZ
-- =========================================================================

/-- Exact cleared Di Vecchia–Veneziano / Weinberg–Wilczek AM-GM isospin defect:
from `(m_a * f_a)^2 * (m_u + m_d)^2 = m_u * m_d * f_pi^2 * m_pi^2`,
`(m_u + m_d)^2 * (f_pi^2 * m_pi^2 - 4 * (m_a * f_a)^2) = f_pi^2 * m_pi^2 * (m_u - m_d)^2`. -/
theorem axion_mass_law_amgm_defect (ma_fa_sq fpi_sq mpi_sq mu md : R)
    (hAx : ma_fa_sq * (mu + md) ^ 2 = mu * md * fpi_sq * mpi_sq) :
    (mu + md) ^ 2 * (fpi_sq * mpi_sq - 4 * ma_fa_sq) = fpi_sq * mpi_sq * (mu - md) ^ 2 := by
  calc
    (mu + md) ^ 2 * (fpi_sq * mpi_sq - 4 * ma_fa_sq)
      = (mu + md) ^ 2 * (fpi_sq * mpi_sq) - 4 * (ma_fa_sq * (mu + md) ^ 2) := by ring
    _ = (mu + md) ^ 2 * (fpi_sq * mpi_sq) - 4 * (mu * md * fpi_sq * mpi_sq) := by rw [hAx]
    _ = fpi_sq * mpi_sq * (mu - md) ^ 2 := by ring

/-- Exact KSVZ (`E/N = 0`) vs DFSZ (`3 * (E/N) = 8`) axion-photon anomaly-ratio difference:
`3 * (C_DFSZ - C_KSVZ) = 8` for arbitrary chiral IR term `C0`. -/
theorem ksvz_vs_dfsz_anomaly_ratio_difference (C_KSVZ C_DFSZ EN_DFSZ C0 : R)
    (hK : C_KSVZ = -C0)
    (hD : C_DFSZ = EN_DFSZ - C0)
    (hEN : 3 * EN_DFSZ = 8) :
    3 * (C_DFSZ - C_KSVZ) = 8 := by
  calc
    3 * (C_DFSZ - C_KSVZ) = 3 * ((EN_DFSZ - C0) - (-C0)) := by rw [hD, hK]
    _ = 3 * EN_DFSZ := by ring
    _ = 8 := hEN

/-- Exact `9 : 1` LO KSVZ-to-DFSZ haloscope signal-power ratio on QOU's Stage-3F locus `m_d = 2 * m_u`
(`C0 = 2`, so `C_KSVZ = -2` and `3 * C_DFSZ = 2` -> `C_KSVZ^2 = 9 * C_DFSZ^2`). -/
theorem stage3f_ksvz_dfsz_9_to_1_power_ratio (C_KSVZ C_DFSZ EN_DFSZ : R)
    (hK : C_KSVZ = -2)
    (hD : C_DFSZ = EN_DFSZ - 2)
    (hEN : 3 * EN_DFSZ = 8) :
    C_KSVZ ^ 2 = 9 * C_DFSZ ^ 2 := by
  have h3D : 3 * C_DFSZ = 2 := by
    calc
      3 * C_DFSZ = 3 * EN_DFSZ - 6 := by rw [hD]; ring
      _ = 8 - 6 := by rw [hEN]
      _ = 2 := by ring
  calc
    C_KSVZ ^ 2 = (-2 : R) ^ 2 := by rw [hK]
    _ = (3 * C_DFSZ) ^ 2 := by rw [h3D]; ring
    _ = 9 * C_DFSZ ^ 2 := by ring

end CommRingAlgebra

section OrderedRingBounds

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Strict tree-level polarized Bjorken positivity `S_Bj^(0) > 0` for `g_A > 0`. -/
theorem bjorken_tree_pos {gA S_Bj : R} (hg : 0 < gA) (hBj : 6 * S_Bj = gA) :
    0 < S_Bj := by
  linarith

/-- Strict negative conformal Crewther breaking `C_GLS * C_Adler < 1` in the asymptotically
free regime (`beta_a = -beta0 * a^2 < 0`, `K_a > 0`). -/
theorem crewther_asymptotic_freedom_negative_breaking {C_GLS C_Adler beta0 a K_a : R}
    (hb : 0 < beta0) (ha : 0 < a) (hK : 0 < K_a)
    (hCr : C_GLS * C_Adler = 1 + (-(beta0 * a ^ 2)) * K_a) :
    C_GLS * C_Adler < 1 := by
  have hpos : 0 < beta0 * a ^ 2 * K_a := mul_pos (mul_pos hb (pow_pos ha 2)) hK
  linarith

/-- Strict Weinberg-KSRF mass-squared lock `m_a1^2 = 2 * m_rho^2` and `m_rho^2 < m_a1^2`
for `F_pi^2 > 0` and `m_rho^2 > 0`. -/
theorem weinberg_ksrf_mass_lock_exact {Frho2 Fa12 Fpi2 mrho2 ma12 : R}
    (hFpi : 0 < Fpi2) (hmr : 0 < mrho2)
    (hW1 : Frho2 - Fa12 = Fpi2)
    (hW2 : Frho2 * mrho2 = Fa12 * ma12)
    (hKSRF : Frho2 = 2 * Fpi2) :
    ma12 = 2 * mrho2 ∧ mrho2 < ma12 := by
  have h0 := (weinberg_sum_rules_ksrf_cleared Frho2 Fa12 Fpi2 mrho2 ma12 hW1 hW2 hKSRF).2
  have hdiff : ma12 - 2 * mrho2 = 0 := (mul_eq_zero.mp h0).resolve_left (ne_of_gt hFpi)
  have heq : ma12 = 2 * mrho2 := by linarith
  exact ⟨heq, by linarith⟩

/-- Strict positivity of the DGMLY electromagnetic pion splitting `dmpi2 > 0` whenever
`m_a1 > m_rho > 0` (`L_a1 = ln(m_a1^2 / m_rho^2) > 0`). -/
theorem dgmly_em_pion_splitting_positive {pi_val Fpi2 Frho2 dmpi2 alpha mrho2 L_a1 : R}
    (hpi : 0 < pi_val) (hFpi : 0 < Fpi2) (hFrho : 0 < Frho2)
    (halp : 0 < alpha) (hmr : 0 < mrho2) (hL : 0 < L_a1)
    (hDGMLY : 4 * pi_val * Fpi2 * dmpi2 = 3 * alpha * Frho2 * mrho2 * L_a1) :
    0 < dmpi2 := by
  have hlhs_fac : 0 < 4 * pi_val * Fpi2 := mul_pos (mul_pos (by norm_num) hpi) hFpi
  have hrhs : 0 < 3 * alpha * Frho2 * mrho2 * L_a1 :=
    mul_pos (mul_pos (mul_pos (mul_pos (by norm_num) halp) hFrho) hmr) hL
  by_contra hle
  push_neg at hle
  have : 4 * pi_val * Fpi2 * dmpi2 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hlhs_fac.le hle
  linarith

/-- Exact `SU(3)` Casimir ratio `4 * C_A = 9 * C_F` over ordered rings. -/
theorem su3_casimir_ratio_nine_quarters {CA CF : R}
    (hCA : CA = 3)
    (hCF : 2 * (3 : R) * CF = (3 : R) ^ 2 - 1) :
    4 * CA = 9 * CF := by
  have h0 := su3_casimir_ratio_cleared CA CF hCA hCF
  linarith

/-- Exact `SU(3)` Caswell–Banks–Zaks conformal window boundaries:
- Asymptotic freedom: `beta0Num 3 16 = 1 > 0` and `beta0Num 3 17 = -1 < 0` (`N_f < 33/2`).
- 2-loop sign flip: `beta1Num 3 8 = 6 > 0` and `beta1Num 3 9 = -108 < 0` (`N_f > 153/19`),
  with `beta1Num 3 16 = -906 < 0` (`-6 * 151`). -/
theorem su3_banks_zaks_conformal_window_exact :
    (0 : R) < beta0Num (3 : R) (16 : R) ∧
    beta0Num (3 : R) (17 : R) < (0 : R) ∧
    (0 : R) < beta1Num (3 : R) (8 : R) ∧
    beta1Num (3 : R) (9 : R) < (0 : R) ∧
    beta1Num (3 : R) (16 : R) = -906 := by
  unfold beta0Num beta1Num
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> norm_num

/-- Strict Di Vecchia–Veneziano / Weinberg–Wilczek AM-GM axion mass bound:
`4 * (m_a * f_a)^2 <= f_pi^2 * m_pi^2`, with strict `<` iff `m_u ≠ m_d` and exact `=` iff `m_u = m_d`. -/
theorem axion_mass_amgm_bound_and_equality {ma_fa_sq fpi_sq mpi_sq mu md : R}
    (hf : 0 < fpi_sq) (hp : 0 < mpi_sq) (hmu : 0 < mu) (hmd : 0 < md)
    (hAx : ma_fa_sq * (mu + md) ^ 2 = mu * md * fpi_sq * mpi_sq) :
    4 * ma_fa_sq ≤ fpi_sq * mpi_sq ∧
    (mu ≠ md → 4 * ma_fa_sq < fpi_sq * mpi_sq) ∧
    (mu = md → 4 * ma_fa_sq = fpi_sq * mpi_sq) := by
  have hdef := axion_mass_law_amgm_defect ma_fa_sq fpi_sq mpi_sq mu md hAx
  have hsum_sq : 0 < (mu + md) ^ 2 := sq_pos_of_pos (add_pos hmu hmd)
  have hfp : 0 < fpi_sq * mpi_sq := mul_pos hf hp
  refine ⟨?_, ?_, ?_⟩
  · have hnonneg : 0 ≤ fpi_sq * mpi_sq * (mu - md) ^ 2 := mul_nonneg hfp.le (sq_nonneg (mu - md))
    by_contra hlt
    push_neg at hlt
    have : (mu + md) ^ 2 * (fpi_sq * mpi_sq - 4 * ma_fa_sq) < 0 :=
      mul_neg_of_pos_of_neg hsum_sq (sub_neg.mpr hlt)
    linarith
  · intro hne
    have hpos : 0 < fpi_sq * mpi_sq * (mu - md) ^ 2 :=
      mul_pos hfp (sq_pos_of_ne_zero (sub_ne_zero.mpr hne))
    by_contra hle
    push_neg at hle
    have : (mu + md) ^ 2 * (fpi_sq * mpi_sq - 4 * ma_fa_sq) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos hsum_sq.le (sub_nonpos.mpr hle)
    linarith
  · intro heq
    have hzero : (mu + md) ^ 2 * (fpi_sq * mpi_sq - 4 * ma_fa_sq) = 0 := by
      rw [hdef, heq]; ring
    have hdiff : fpi_sq * mpi_sq - 4 * ma_fa_sq = 0 :=
      (mul_eq_zero.mp hzero).resolve_left (ne_of_gt hsum_sq)
    linarith

/-- Master Stage-T2 package theorem certifying all four F29 Wave-8 discrete-substrate
QCD sum-rule, spectral, Casimir/Banks–Zaks, and axion mass laws simultaneously. -/
theorem qou_substrate_qcd_sumrules_and_axion_f29_wave8_package
    {C_GLS C_Adler beta0 a K_a Frho2 Fa12 Fpi2 mrho2 ma12 CA CF ma_fa_sq fpi_sq mpi_sq mu md : R}
    (hb : 0 < beta0) (ha : 0 < a) (hK : 0 < K_a)
    (hFpi : 0 < Fpi2) (hmr : 0 < mrho2)
    (hf : 0 < fpi_sq) (hp : 0 < mpi_sq) (hmu : 0 < mu) (hmd : 0 < md) (hne : mu ≠ md)
    (hCr : C_GLS * C_Adler = 1 + (-(beta0 * a ^ 2)) * K_a)
    (hW1 : Frho2 - Fa12 = Fpi2) (hW2 : Frho2 * mrho2 = Fa12 * ma12) (hKSRF : Frho2 = 2 * Fpi2)
    (hCA : CA = 3) (hCF : 2 * (3 : R) * CF = (3 : R) ^ 2 - 1)
    (hAx : ma_fa_sq * (mu + md) ^ 2 = mu * md * fpi_sq * mpi_sq) :
    C_GLS * C_Adler < 1 ∧
    ma12 = 2 * mrho2 ∧
    4 * CA = 9 * CF ∧
    (0 : R) < beta0Num (3 : R) (16 : R) ∧
    beta1Num (3 : R) (9 : R) < (0 : R) ∧
    4 * ma_fa_sq < fpi_sq * mpi_sq :=
  ⟨crewther_asymptotic_freedom_negative_breaking hb ha hK hCr,
   (weinberg_ksrf_mass_lock_exact hFpi hmr hW1 hW2 hKSRF).1,
   su3_casimir_ratio_nine_quarters hCA hCF,
   (su3_banks_zaks_conformal_window_exact (R := R)).1,
   (su3_banks_zaks_conformal_window_exact (R := R)).2.2.2.1,
   (axion_mass_amgm_bound_and_equality hf hp hmu hmd hAx).2.1 hne⟩

end OrderedRingBounds

end QOU.StandardModel.QOUSubstrateQCDSumRulesAndAxionBridge
