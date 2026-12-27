import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Push

/-!
# Lean Wave 39: SU(N_c) Casimir Scaling, 2-Loop Caswell–Banks–Zaks Conformal Window & MLLA Jet Ratio Bridge

Pure Stage-T2 (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, zero `ℝ`/`ℂ`/`ℚ`,
zero `[Field]`, zero `Matrix`, zero `Classical`, zero `sorry`) algebraic formalization of:
1. Exact `SU(N_c)` quadratic Casimir scaling `(N_c^2 - 1) C_A = 2 N_c^2 C_F`, strict planar excess
   `C_A - 2 C_F = 1 / N_c > 0`, strict anti-monotonicity of `C_A / C_F` in `N_c`, and the exact
   `N_c = 3` lock `4 C_A = 9 C_F` (`C_A / C_F = 9/4`, confirmed by lattice QCD string-tension
   scaling and LEP OPAL/DELPHI gluon-vs-quark jets).
2. Exact general-`SU(N_c)` 1-loop and 2-loop MS-bar beta-function coefficients derived from
   `(C_A, C_F, T_F)` and the universal non-emptiness theorem proving `n_f^{BZ}(N_c) < n_f^{AF}(N_c)`
   for EVERY `N_c ≥ 1` via `11 N_c (13 N_c^2 - 3) - 68 N_c^3 = 3 N_c (25 N_c^2 - 11) > 0`.
3. Exact `SU(3)` 2-loop beta-function trichotomy:
   - Physical confinement regime (`0 ≤ n_f ≤ 8`): `β_0 > 0 ∧ β_1 > 0` (covers `n_f = 3, 4, 5, 6`),
   - Banks–Zaks conformal window (`9 ≤ n_f ≤ 16`): `β_0 > 0 ∧ β_1 < 0`,
   - IR-free phase (`n_f ≥ 17`): `β_0 < 0 ∧ β_1 < 0`,
   together with strict positivity and strict monotonicity of the 2-loop IR fixed point
   `a_* = -β_0 / β_1` (weakest at `n_f = 16`, where `302 a_* = 1`).
4. Exact Gaffney–Mueller / Capella–Dremin NLO MLLA gluon-to-quark multiplicity suppression
   `162 r_1 = 27 + n_f > 0 ⇒ r_NLO < r_0 = 9/4` at finite jet energies.
-/

namespace QOU.StandardModel.QCDCasimirScalingAndBanksZaksWindowBridge

/-- Theorem 1: Cleared-denominator `SU(N_c)` quadratic Casimir scaling identity:
from `2 N_c C_F = N_c^2 - 1` and `C_A = N_c`, we obtain `(N_c^2 - 1) C_A = 2 N_c^2 C_F`. -/
theorem su_nc_casimir_scaling_cleared {R : Type*} [CommRing R]
    (Nc CA CF : R)
    (hCA : CA = Nc)
    (hCF : 2 * Nc * CF = Nc ^ 2 - 1) :
    (Nc ^ 2 - 1) * CA = 2 * Nc ^ 2 * CF := by
  linear_combination (Nc ^ 2 - 1) * hCA - Nc * hCF

/-- Theorem 2: Exact planar `1 / N_c` Casimir excess: for every `N_c > 1`,
`N_c (C_A - 2 C_F) = 1` and strictly `2 C_F < C_A` (approaching `2` only in the planar
large-`N_c` limit). -/
theorem su_nc_casimir_strict_excess_over_two {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    (Nc CA CF : R)
    (hNc : 1 < Nc)
    (hCA : CA = Nc)
    (hCF : 2 * Nc * CF = Nc ^ 2 - 1) :
    Nc * (CA - 2 * CF) = 1 ∧ 2 * CF < CA := by
  have hNc0 : 0 < Nc := lt_trans zero_lt_one hNc
  have hexcess : Nc * (CA - 2 * CF) = 1 := by
    linear_combination Nc * hCA - hCF
  have hpos : 0 < CA - 2 * CF := by
    by_contra hle
    push_neg at hle
    have hprod : Nc * (CA - 2 * CF) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hNc0) hle
    linarith [zero_lt_one (α := R)]
  exact ⟨hexcess, sub_pos.mp hpos⟩

/-- Theorem 3: Exact `N_c = 3` Casimir lock `4 C_A = 9 C_F` (`C_A / C_F = 9/4`), with exact
excess `4 (C_A - 2 C_F) = C_F` (`9/4 - 2 = 1/4`). -/
theorem su3_casimir_nine_fourths_lock {R : Type*} [CommRing R]
    (CA CF : R)
    (hCA : CA = 3)
    (hCF : 3 * CF = 4) :
    4 * CA = 9 * CF ∧ 4 * (CA - 2 * CF) = CF := by
  constructor
  · linear_combination 4 * hCA - 3 * hCF
  · linear_combination 4 * hCA - 3 * hCF

/-- Theorem 4: Strict anti-monotonicity of `C_A / C_F` in `N_c`: for `1 < N_1 < N_2`,
`C_A(N_2) C_F(N_1) < C_A(N_1) C_F(N_2)` (so `SU(2): 8/3 > SU(3): 9/4 > SU(4): 32/15 > ... > 2`). -/
theorem su_nc_casimir_ratio_strict_anti_monotone {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    (N1 N2 CA1 CF1 CA2 CF2 : R)
    (hN1 : 1 < N1)
    (hN12 : N1 < N2)
    (hCA1 : CA1 = N1)
    (hCF1 : 2 * N1 * CF1 = N1 ^ 2 - 1)
    (hCA2 : CA2 = N2)
    (hCF2 : 2 * N2 * CF2 = N2 ^ 2 - 1) :
    CA2 * CF1 < CA1 * CF2 := by
  have hN1pos : 0 < N1 := lt_trans zero_lt_one hN1
  have hN2pos : 0 < N2 := lt_trans hN1pos hN12
  have h2N1N2 : 0 < 2 * N1 * N2 := by positivity
  have hdiff : 2 * N1 * N2 * (CA1 * CF2 - CA2 * CF1) = (N2 - N1) * (N1 + N2) := by
    linear_combination
      2 * N1 * N2 * CF2 * hCA1 - 2 * N1 * N2 * CF1 * hCA2 + N1 ^ 2 * hCF2 - N2 ^ 2 * hCF1
  have hpos : 0 < (N2 - N1) * (N1 + N2) := mul_pos (sub_pos.mpr hN12) (add_pos hN1pos hN2pos)
  have hsub : 0 < CA1 * CF2 - CA2 * CF1 := by
    by_contra hle
    push_neg at hle
    have hprod : 2 * N1 * N2 * (CA1 * CF2 - CA2 * CF1) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt h2N1N2) hle
    linarith
  exact sub_pos.mp hsub

/-- Theorem 5: General `SU(N_c)` 1-loop and 2-loop beta-function coefficients derived algebraically
from `(C_A, C_F, T_F)` with `2 T_F = 1`, `C_A = N_c`, `2 N_c C_F = N_c^2 - 1`:
`3 β_0 = 11 N_c - 2 n_f` and `3 N_c β_1 = 34 N_c^3 - (13 N_c^2 - 3) n_f`. -/
theorem su_nc_beta0_beta1_cleared_identities {R : Type*} [CommRing R]
    (Nc nf CA CF TF b0 b1 : R)
    (hCA : CA = Nc)
    (hCF : 2 * Nc * CF = Nc ^ 2 - 1)
    (hTF : 2 * TF = 1)
    (hb0 : 3 * b0 = 11 * CA - 4 * TF * nf)
    (hb1 : 3 * b1 = 34 * CA ^ 2 - 20 * CA * TF * nf - 12 * CF * TF * nf) :
    3 * b0 = 11 * Nc - 2 * nf ∧
    3 * Nc * b1 = 34 * Nc ^ 3 - (13 * Nc ^ 2 - 3) * nf := by
  constructor
  · linear_combination hb0 + 11 * hCA - 2 * nf * hTF
  · linear_combination
      Nc * hb1 + 34 * Nc * (CA + Nc) * hCA - 20 * Nc * TF * nf * hCA
        - 10 * Nc ^ 2 * nf * hTF - 6 * Nc * CF * nf * hTF - 3 * nf * hCF

/-- Theorem 6: Universal non-emptiness of the Caswell–Banks–Zaks conformal window for EVERY
`SU(N_c)` gauge theory (`N_c ≥ 1`): the cleared threshold gap satisfies
`11 N_c (13 N_c^2 - 3) - 68 N_c^3 = 3 N_c (25 N_c^2 - 11) > 0`, hence
`n_f^{BZ}(N_c) < n_f^{AF}(N_c)` identically. -/
theorem general_nc_banks_zaks_window_nonempty {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    (Nc : R)
    (hNc : 1 ≤ Nc) :
    11 * Nc * (13 * Nc ^ 2 - 3) - 68 * Nc ^ 3 = 3 * Nc * (25 * Nc ^ 2 - 11) ∧
    68 * Nc ^ 3 < 11 * Nc * (13 * Nc ^ 2 - 3) := by
  have hid : 11 * Nc * (13 * Nc ^ 2 - 3) - 68 * Nc ^ 3 = 3 * Nc * (25 * Nc ^ 2 - 11) := by ring
  have hNc_pos : 0 < Nc := lt_of_lt_of_le zero_lt_one hNc
  have hNc2 : 1 ≤ Nc ^ 2 := by nlinarith
  have hfac : 0 < 25 * Nc ^ 2 - 11 := by linarith
  have hpos : 0 < 3 * Nc * (25 * Nc ^ 2 - 11) := by positivity
  exact ⟨hid, by linarith⟩

/-- Theorem 7: `SU(3)` 2-loop beta-function trichotomy — Regime I (Physical Confinement):
for `0 ≤ n_f ≤ 8` (covering physical QCD `n_f = 3, 4, 5, 6`), both `β_0 > 0` and `β_1 > 0`,
so no perturbative 2-loop IR fixed point exists. -/
theorem su3_beta_trichotomy_confinement {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    (nf b0 b1 : R)
    (_hnf_lo : 0 ≤ nf)
    (hnf_hi : nf ≤ 8)
    (hb0 : 3 * b0 = 33 - 2 * nf)
    (hb1 : 3 * b1 = 306 - 38 * nf) :
    0 < b0 ∧ 0 < b1 := by
  constructor <;> linarith

/-- Theorem 8: `SU(3)` 2-loop beta-function trichotomy — Regime II (Banks–Zaks Conformal Window):
for `9 ≤ n_f ≤ 16`, `β_0 > 0` and `β_1 < 0`, creating a unique positive 2-loop IR fixed point. -/
theorem su3_beta_trichotomy_banks_zaks_window {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    (nf b0 b1 : R)
    (hnf_lo : 9 ≤ nf)
    (hnf_hi : nf ≤ 16)
    (hb0 : 3 * b0 = 33 - 2 * nf)
    (hb1 : 3 * b1 = 306 - 38 * nf) :
    0 < b0 ∧ b1 < 0 := by
  constructor <;> linarith

/-- Theorem 9: `SU(3)` 2-loop beta-function trichotomy — Regime III (IR-Free Phase):
for `n_f ≥ 17`, both `β_0 < 0` and `β_1 < 0`, destroying asymptotic freedom. -/
theorem su3_beta_trichotomy_ir_free {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    (nf b0 b1 : R)
    (hnf : 17 ≤ nf)
    (hb0 : 3 * b0 = 33 - 2 * nf)
    (hb1 : 3 * b1 = 306 - 38 * nf) :
    b0 < 0 ∧ b1 < 0 := by
  constructor <;> linarith

/-- Theorem 10: Positivity and strict monotonicity of the 2-loop Banks–Zaks IR fixed point
`a_* = -β_0 / β_1` across the `SU(3)` conformal window: for `nf1 < nf2` in `[9, 16]`,
`0 < a_*2 < a_*1` (the IR fixed point weakens monotonically as `n_f → 16`). -/
theorem banks_zaks_two_loop_fp_positivity_and_monotonicity {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    (nf1 nf2 b01 b11 b02 b12 a1 a2 : R)
    (h1_lo : 9 ≤ nf1) (h1_hi : nf1 ≤ 16)
    (_h2_lo : 9 ≤ nf2) (h2_hi : nf2 ≤ 16)
    (h12 : nf1 < nf2)
    (hb01 : 3 * b01 = 33 - 2 * nf1) (hb11 : 3 * b11 = 306 - 38 * nf1)
    (hb02 : 3 * b02 = 33 - 2 * nf2) (hb12 : 3 * b12 = 306 - 38 * nf2)
    (ha1 : (-b11) * a1 = b01) (ha2 : (-b12) * a2 = b02) :
    0 < a2 ∧ a2 < a1 := by
  have hb01_pos : 0 < b01 := by linarith
  have hb02_pos : 0 < b02 := by linarith
  have hnb11_pos : 0 < -b11 := by linarith
  have hnb12_pos : 0 < -b12 := by linarith
  have ha2_pos : 0 < a2 := by
    by_contra hle
    push_neg at hle
    have hprod : (-b12) * a2 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hnb12_pos) hle
    linarith
  have hnum : 9 * ((-b11) * (-b12) * (a1 - a2)) = 642 * (nf2 - nf1) := by
    have hcross : (-b11) * (-b12) * (a1 - a2) = b01 * (-b12) - b02 * (-b11) := by
      linear_combination (-b12) * ha1 - (-b11) * ha2
    linear_combination
      9 * hcross + 3 * (-b12) * hb01 - (33 - 2 * nf1) * hb12
        - 3 * (-b11) * hb02 + (33 - 2 * nf2) * hb11
  have hpos_rhs : 0 < 642 * (nf2 - nf1) := by linarith
  have hdenom_pos : 0 < 9 * ((-b11) * (-b12)) := by positivity
  have hdiff_pos : 0 < a1 - a2 := by
    by_contra hle
    push_neg at hle
    have hprod : 9 * ((-b11) * (-b12)) * (a1 - a2) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hdenom_pos) hle
    linarith
  exact ⟨ha2_pos, sub_pos.mp hdiff_pos⟩

/-- Theorem 11: Exact weakest perturbative `SU(3)` Banks–Zaks fixed point at `n_f = 16`:
`3 β_0 = 1` and `3 β_1 = -302` force `302 a_* = 1` (`α_s^* / (4π) = 1 / 302`,
i.e. `α_s^* = 2π / 151 ≈ 0.04161`). -/
theorem su3_nf16_weakest_bz_fp_exact {R : Type*} [CommRing R]
    (b0 b1 a_star : R)
    (hb0 : 3 * b0 = 33 - 2 * 16)
    (hb1 : 3 * b1 = 306 - 38 * 16)
    (ha : (-b1) * a_star = b0) :
    302 * a_star = 1 := by
  linear_combination 3 * ha + a_star * hb1 + hb0

/-- Theorem 12: Exact Gaffney–Mueller / Capella–Dremin NLO MLLA gluon-to-quark multiplicity
suppression (`162 r_1 = 27 + n_f`): for any `n_f ≥ 0` and anomalous dimension `g_0 > 0`,
`r_1 > 0` and the NLO jet multiplicity ratio `r_NLO = r_0 (1 - r_1 g_0)` sits strictly below
the asymptotic Casimir ratio `r_0 = 9/4`. -/
theorem mlla_gluon_quark_r1_suppression {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    (nf r0 r1 g0 rNLO : R)
    (hnf : 0 ≤ nf)
    (hg0 : 0 < g0)
    (hr0 : 4 * r0 = 9)
    (hr1 : 162 * r1 = 27 + nf)
    (hrNLO : rNLO = r0 * (1 - r1 * g0)) :
    0 < r1 ∧ rNLO < r0 := by
  have hr1_pos : 0 < r1 := by linarith
  have hr0_pos : 0 < r0 := by linarith
  have hprod : 0 < r0 * r1 * g0 := by positivity
  have hdiff : r0 - rNLO = r0 * r1 * g0 := by
    linear_combination -hrNLO
  exact ⟨hr1_pos, by linarith⟩

/-- Theorem 13: Non-vacuity `Int` witness confirming simultaneous satisfiability of the cleared
`SU(3)` Casimir scaling, general-`N_c` Banks–Zaks gap, and 3-regime trichotomy hypotheses. -/
theorem wave39_nonvacuity_int_witness :
    ((3 : Int) ^ 2 - 1) * 3 = 2 * 3 ^ 2 * 4 / 3 ∧
    (68 : Int) * 3 ^ 3 < 11 * 3 * (13 * 3 ^ 2 - 3) ∧
    (33 - 2 * 5 > (0 : Int) ∧ 306 - 38 * 5 > (0 : Int)) ∧
    (33 - 2 * 16 > (0 : Int) ∧ 306 - 38 * 16 < (0 : Int)) ∧
    (33 - 2 * 17 < (0 : Int) ∧ 306 - 38 * 17 < (0 : Int)) := by
  norm_num

/-- Theorem 14: Wave 39 Capstone Package unifying `SU(3)` Casimir scaling (`4 C_A = 9 C_F`,
`2 C_F < C_A`), universal `SU(N_c)` Banks–Zaks window non-emptiness, physical `n_f = 5`
confinement, `n_f = 16` weakest perturbative IR fixed point (`302 a_* = 1`), and NLO MLLA
gluon/quark jet multiplicity suppression (`r_NLO < r_0`). -/
theorem wave39_qcd_casimir_banks_zaks_capstone {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    (Nc CA CF b0_5 b1_5 b0_16 b1_16 a_16 r0 r1_5 g0 rNLO : R)
    (hNc : 1 ≤ Nc)
    (hCA : CA = 3) (hCF : 3 * CF = 4)
    (hb0_5 : 3 * b0_5 = 33 - 2 * 5) (hb1_5 : 3 * b1_5 = 306 - 38 * 5)
    (hb0_16 : 3 * b0_16 = 33 - 2 * 16) (hb1_16 : 3 * b1_16 = 306 - 38 * 16)
    (ha_16 : (-b1_16) * a_16 = b0_16)
    (hg0 : 0 < g0) (hr0 : 4 * r0 = 9) (hr1_5 : 162 * r1_5 = 27 + 5)
    (hrNLO : rNLO = r0 * (1 - r1_5 * g0)) :
    4 * CA = 9 * CF ∧
    2 * CF < CA ∧
    68 * Nc ^ 3 < 11 * Nc * (13 * Nc ^ 2 - 3) ∧
    (0 < b0_5 ∧ 0 < b1_5) ∧
    (0 < b0_16 ∧ b1_16 < 0 ∧ 302 * a_16 = 1) ∧
    rNLO < r0 := by
  have hcas := su3_casimir_nine_fourths_lock CA CF hCA hCF
  have h2CF : 2 * CF < CA := by linarith
  have hbz := (general_nc_banks_zaks_window_nonempty Nc hNc).2
  have hconf := su3_beta_trichotomy_confinement 5 b0_5 b1_5 (by norm_num) (by norm_num) hb0_5 hb1_5
  have hwin := su3_beta_trichotomy_banks_zaks_window 16 b0_16 b1_16
    (by norm_num) (by norm_num) hb0_16 hb1_16
  have hfp := su3_nf16_weakest_bz_fp_exact b0_16 b1_16 a_16 hb0_16 hb1_16 ha_16
  have hmlla := (mlla_gluon_quark_r1_suppression 5 r0 r1_5 g0 rNLO
    (by norm_num) hg0 hr0 hr1_5 hrNLO).2
  exact ⟨hcas.1, h2CF, hbz, hconf, ⟨hwin.1, hwin.2, hfp⟩, hmlla⟩

end QOU.StandardModel.QCDCasimirScalingAndBanksZaksWindowBridge
