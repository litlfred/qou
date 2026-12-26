/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.LinearCombination

/-!
# F20 Residual Atoms Bridge: Non-Circular `R_Bor` Kepler FCC Selection & Exact 64-Dim `SU(6)` Axial-Charge No-Go / Radiative Matching

Pure ring-first Stage-`T2` (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
ONLY prebuilt Mathlib imports, zero `ℝ`/`ℂ`/`ℚ`, zero `[Field]`, zero `Matrix`, zero `Classical`,
zero `Float`, zero `sorry`, zero custom axioms) attacking the two exact residual open atoms of
Free Factor `F20` isolated in `F20BorromeanNucleonMomentsAndNeutronLifetimeBridge`:

1. **Atom 1 — Non-Circular Borromean Radius `R_Bor` vs Classical `R_4` Exclusion via `N47` Kepler FCC Packing (`§1` & `§4`):**
   - Exact cleared `q`-Catalan alternating contraction bounds for `q > 1`:
     `3 < [3]_q < [5]_q` (`[3]_q = 3 + |Q|(|Q| + 4)`), forcing
     `0 < 1 - 1/(3[3]_q) < G_q(q) < 1 - 1/(3[3]_q) + 1/(5[5]_q) < 1` (cleared over `[CommRing R]`),
     hence strictly `0 < R_Bor = 4 G_q(q) lbar_p < 4 lbar_p = R_4`.
   - Exact cleared `N47` `D₃` FCC touching-bag packing law (`d = (3/2) lbar_pi`, `eta_Kepler = pi / (3 sqrt 2)`):
     `27 * rho³ * eta_bag = 64 * (M_p R * mu_pi)³ * eta_Kepler`, yielding over every ordered ring
     `eta_bag <= eta_Kepler ↔ 4 (M_p R) mu_pi <= 3 rho`.
   - Proves over every ordered commutative ring that whenever
     `4 (M_p R_Bor) mu_pi < 3 rho < 16 mu_pi`, classical `R_4` (`M_p R_4 = 4`) **strictly violates
     the Kepler FCC non-overlapping bag-wall ceiling** (`eta_bag(R_4) > eta_Kepler`, `+28.90%`
     overpacking on pure-QOU `m_pi / M_p`) while `R_Bor` strictly satisfies it
     (`eta_bag(R_Bor) < eta_Kepler`, `99.31%` of Kepler). Here `M_p R` is the rms radius (`rho * R_bag = R_rms`). The F20 probe takes
     `R` as the bag wall instead (`rho = 1`); then `16 mu_pi < 3` and both radii fit, so this result
     does not select `R_Bor` there (docs/audits/2026-12-26-f20-bag-radius-pressure-balance.md).

2. **Atom 2 — Exact 64-Dim `SU(6)` 1-Pion-Loop `N + Delta(1232)` Axial Quenching No-Go Theorem (`§2` & `§4`):**
   - From the exact 64-dimensional 3-quark `SU(6)` Hilbert space (`norm_N = 25`, `norm_D = 32`,
     axial one-pion-loop vertex weights `c_NN = 25/225 = 1/9`, `c_ND = 256/225`, `c_DD = 160/225 = 32/45`,
     degenerate ratio `441 / 513 = 49 / 57 < 1`):
   - Exact `[CommRing R]` cleared difference identity:
     `su6AxialLoopNum225 - su6AxialLoopDen225 = -8 * P₀ * (25 K_N - 32 K_ND + 16 K_D)`,
     with exact positive-definite sum-of-squares completion:
     `25 K_N * (25 K_N - 32 K_ND + 16 K_D) = (25 K_N - 16 K_ND)² + 144 K_N K_D + 256 (K_N K_D - K_ND²)`.
   - Proves **UNCONDITIONALLY** over every ordered commutative ring that for ANY `P₀ > 0` and ANY
     Cauchy–Schwarz pion-loop integrals `K_N > 0, K_D > 0, K_ND² <= K_N K_D`:
     `su6AxialLoopNum225 < su6AxialLoopDen225` strictly (`g_A^{1-pion-loop (N + Delta)} < g_A^{(0)}` ALWAYS!).
   - Thus static `N + Delta(1232)` one-pion loops **strictly quench `g_A`** and can NEVER close a
     positive `+delta g_A > 0` deficit (sharply contrasting with pion-in-flight enhancement of `mu_V`).

3. **Positive-Sign Microscopic Axial Mechanisms: Born Radiative Dressing, CM-Recoil `4:2:1` Transfer & Goldberger–Treiman (`§3` & `§4`):**
   - Exact QOU axial Born radiative dressing positivity: for `0 < g_A` with `g_A² < 6` and `a2pi > 0`,
     `4 g_A (c_born^A - c_born^V) = 3 (6 - g_A²) > 0`, forcing `g_A < lambda_*` and strictly lowering `tau_n`.
   - Exact Dirac-cavity CM-recoil lower-component transfer lock (`Q_A = 1 - (4/3) P_L`):
     reducing the spurious lower-component probability `P_L` by `delta P_L > 0` increases
     `(Q_A, Q_orb, mu_S)` in the exact rigid ratio `4 : 2 : 1`.
   - Exact cleared Goldberger–Treiman discrepancy identity and strict sign equivalence
     `Delta_GT > 0 ↔ M_N g_A < f_pi g_{pi NN}`.

4. **Honest `§3b-cond` Open-Boundary Premise (`§5`, zero global instances, `fake_retirements = 0`):**
   - `F20MicroscopicAxialAndRadiusPremise` honestly records both (a) the `N47` + MIT cavity premise
     underlying non-empirical `R_Bor` selection and (b) the remaining `+0.209%` (`lambda_*^{qCG}`) /
     `+0.466%` (`lambda_*^{CB}`) microscopic axial-charge matching gap (`F20` stays OPEN).
-/

set_option autoImplicit false

namespace QOU.Nuclear.F20MicroscopicAxialChargeAndBorromeanRadiusBridge

/-! ## §1. Ring-First `q`-Catalan Contraction & `N47` Kepler FCC Bag-Packing Algebra (`[CommRing R]`) -/

section CommRingAlgebra

variable {R : Type*} [CommRing R]

/-- `N64` bulk quantum-pressure gap `|Q| = q + q⁻¹ - 2`. -/
def bulkGap (q qi : R) : R := q + qi - 2

/-- Balanced `q`-integers `[3]_q` and `[5]_q`. -/
def qInt3 (q qi : R) : R := q ^ 2 + 1 + qi ^ 2
def qInt5 (q qi : R) : R := q ^ 4 + q ^ 2 + 1 + qi ^ 2 + qi ^ 4

/-- Cleared 64-dim `SU(6)` 1-pion-loop `N + Delta(1232)` axial renormalization numerator and
wavefunction-renormalization denominator (`225x`-cleared, division-free):
- `225 * Num = 225 + P₀ * (25 K_N + 256 K_ND + 160 K_D)`
- `225 * Den = 225 + P₀ * (225 K_N + 288 K_D)`. -/
def su6AxialLoopNum225 (P0 KN KND KD : R) : R :=
  225 + P0 * (25 * KN + 256 * KND + 160 * KD)

def su6AxialLoopDen225 (P0 KN KD : R) : R :=
  225 + P0 * (225 * KN + 288 * KD)

/-- Exact `[CommRing R]` identities expressing `[3]_q - 3` and `[5]_q - [3]_q` via `|Q|`. -/
theorem qInt3_and_qInt5_bulkGap_identities {q qi : R} (hq : q * qi = 1) :
    qInt3 q qi = 3 + bulkGap q qi * (bulkGap q qi + 4) ∧
      qInt5 q qi - qInt3 q qi = q ^ 4 + qi ^ 4 ∧
      (q ^ 2 - qi ^ 2) ^ 2 = q ^ 4 + qi ^ 4 - 2 := by
  have h2 : q ^ 2 * qi ^ 2 = 1 := by
    calc q ^ 2 * qi ^ 2 = (q * qi) ^ 2 := by ring
      _ = 1 := by rw [hq, one_pow]
  refine ⟨?_, ?_, ?_⟩
  · unfold qInt3 bulkGap; linear_combination -2 * hq
  · unfold qInt5 qInt3; ring
  · linear_combination -2 * h2

/-- Exact cleared `N47` FCC bag-packing fraction identity over any `[CommRing R]`:
with `eta_bag * (3 * d³) = 4 * pi * sq2 * R_bag³`, `eta_K * (3 * sq2) = pi`, `sq2² = 2`,
`2 * d = 3 * lpi`, `rho * R_bag = R_rms`, `R_rms = mpR * lp`, and `lp = mu_pi * lpi`,
we have exact cleared packing laws:
1. `3 * eta_bag * d³ = 24 * eta_K * R_bag³`;
2. `81 * eta_bag * lpi³ = 192 * eta_K * R_bag³`;
3. `81 * rho³ * eta_bag * lpi³ = 192 * (mpR * mu_pi)³ * eta_K * lpi³`. -/
theorem n47_fcc_kepler_packing_cleared_identities
    (eta_bag eta_K pi sq2 R_bag R_rms rho mpR mu_pi d lpi lp : R)
    (h_sq2 : sq2 ^ 2 = 2)
    (h_eta : eta_bag * (3 * d ^ 3) = 4 * pi * sq2 * R_bag ^ 3)
    (h_kepler : eta_K * (3 * sq2) = pi)
    (h_d : 2 * d = 3 * lpi)
    (h_rho : rho * R_bag = R_rms)
    (h_rms : R_rms = mpR * lp)
    (h_mupi : lp = mu_pi * lpi) :
    (3 * eta_bag * d ^ 3 = 24 * eta_K * R_bag ^ 3) ∧
      (81 * eta_bag * lpi ^ 3 = 192 * eta_K * R_bag ^ 3) ∧
      (81 * rho ^ 3 * eta_bag * lpi ^ 3 = 192 * (mpR * mu_pi) ^ 3 * eta_K * lpi ^ 3) := by
  have h1 : 3 * eta_bag * d ^ 3 = 24 * eta_K * R_bag ^ 3 := by
    calc 3 * eta_bag * d ^ 3 = eta_bag * (3 * d ^ 3) := by ring
      _ = 4 * pi * sq2 * R_bag ^ 3 := h_eta
      _ = 4 * (eta_K * (3 * sq2)) * sq2 * R_bag ^ 3 := by rw [← h_kepler]
      _ = 12 * eta_K * sq2 ^ 2 * R_bag ^ 3 := by ring
      _ = 12 * eta_K * 2 * R_bag ^ 3 := by rw [h_sq2]
      _ = 24 * eta_K * R_bag ^ 3 := by ring
  have h2 : 81 * eta_bag * lpi ^ 3 = 192 * eta_K * R_bag ^ 3 := by
    calc 81 * eta_bag * lpi ^ 3 = 3 * eta_bag * (3 * lpi) ^ 3 := by ring
      _ = 3 * eta_bag * (2 * d) ^ 3 := by rw [← h_d]
      _ = 8 * (3 * eta_bag * d ^ 3) := by ring
      _ = 8 * (24 * eta_K * R_bag ^ 3) := by rw [h1]
      _ = 192 * eta_K * R_bag ^ 3 := by ring
  have h3 : 81 * rho ^ 3 * eta_bag * lpi ^ 3 = 192 * (mpR * mu_pi) ^ 3 * eta_K * lpi ^ 3 := by
    have h_r : rho * R_bag = mpR * mu_pi * lpi := by
      rw [h_rho, h_rms, h_mupi]; ring
    calc 81 * rho ^ 3 * eta_bag * lpi ^ 3 = rho ^ 3 * (81 * eta_bag * lpi ^ 3) := by ring
      _ = rho ^ 3 * (192 * eta_K * R_bag ^ 3) := by rw [h2]
      _ = 192 * (rho * R_bag) ^ 3 * eta_K := by ring
      _ = 192 * (mpR * mu_pi * lpi) ^ 3 * eta_K := by rw [h_r]
      _ = 192 * (mpR * mu_pi) ^ 3 * eta_K * lpi ^ 3 := by ring
  exact ⟨h1, h2, h3⟩

/-- Exact MIT `1s_{1/2}` cavity RMS-to-wall-radius gap identity (used to certify `r_rms < R_bag`):
`6 x₀² (x₀ - 1) - (2 x₀³ - 2 x₀² + 4 x₀ - 3) = 4 x₀² (x₀ - 2) + 4 x₀ (x₀ - 1) + 3`. -/
theorem mit_cavity_rms_wall_gap_identity (x0 : R) :
    6 * x0 ^ 2 * (x0 - 1) - (2 * x0 ^ 3 - 2 * x0 ^ 2 + 4 * x0 - 3) =
      4 * x0 ^ 2 * (x0 - 2) + 4 * x0 * (x0 - 1) + 3 := by
  ring

/-! ## §2. Exact 64-Dim `SU(6)` 1-Pion-Loop `N + Delta(1232)` Axial Quenching Algebra (`[CommRing R]`) -/

/-- Exact 64-dim `SU(6)` 1-pion-loop axial sum rules (`225x`-cleared):
1. `N + Delta` probabilities: `25 + 32 = 57` (`225 + 288 = 513`);
2. `N + Delta` axial vertices: `25 + 256 + 160 = 441 = 21²`;
3. Degenerate defect: `441 - 513 = -72 = -8 * 9` (`441 / 513 = 49 / 57 < 1`). -/
theorem su6_64dim_axial_pion_loop_integer_sum_rules :
    (25 : R) + 32 = 57 ∧
      (225 : R) + 288 = 513 ∧
      (25 : R) + 256 + 160 = 441 ∧
      (441 : R) = 21 ^ 2 ∧
      (441 : R) - 513 = -72 ∧
      (57 : R) * 441 = 513 * 49 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- **Exact `[CommRing R]` 64-Dim `SU(6)` Axial-Loop Defect & Sum-of-Squares Completion:**
1. `su6AxialLoopNum225 - su6AxialLoopDen225 = -8 * P₀ * (25 K_N - 32 K_ND + 16 K_D)`;
2. `25 K_N * (25 K_N - 32 K_ND + 16 K_D) = (25 K_N - 16 K_ND)² + 144 K_N K_D + 256 (K_N K_D - K_ND²)`.
Because the right-hand side is an explicit positive-definite sum of squares plus `256` times
the Cauchy–Schwarz defect `K_N K_D - K_ND² ≥ 0`, `25 K_N - 32 K_ND + 16 K_D` is strictly
positive for EVERY valid pion-loop kernel! -/
theorem su6_axial_pion_loop_defect_and_sos_completion (P0 KN KND KD : R) :
    su6AxialLoopNum225 P0 KN KND KD - su6AxialLoopDen225 P0 KN KD =
        -(8 * P0 * (25 * KN - 32 * KND + 16 * KD)) ∧
      25 * KN * (25 * KN - 32 * KND + 16 * KD) =
        (25 * KN - 16 * KND) ^ 2 + 144 * KN * KD + 256 * (KN * KD - KND ^ 2) := by
  unfold su6AxialLoopNum225 su6AxialLoopDen225
  exact ⟨by ring, by ring⟩

/-! ## §3. Born Radiative Dressing, CM-Recoil `4:2:1` Transfer & Goldberger–Treiman Algebra (`[CommRing R]`) -/

/-- Exact cleared QOU axial Born radiative dressing identity:
from `4 * c_V = 3 * g_A` and `4 * g_A * c_A = 18` (`c_A = (3/4)*(6/g_A)`),
the amplitude difference obeys `4 * g_A * (c_A - c_V) = 3 * (6 - g_A²)`. -/
theorem axial_born_radiative_difference_cleared (g_A c_V c_A : R)
    (hV : 4 * c_V = 3 * g_A) (hA : 4 * g_A * c_A = 18) :
    4 * g_A * (c_A - c_V) = 3 * (6 - g_A ^ 2) := by
  linear_combination hA - g_A * hV

/-- Exact cleared Dirac-cavity CM-recoil `4 : 2 : 1` lower-component transfer lock:
starting from the Borromean `1s_{1/2}` cavity locks `4 P_L = 3 (1 - Q_A)`, `2 Q_orb = 1 + Q_A`,
and `4 mu_S = 1 + Q_A` (before and after a CM-recoil reduction `P_L' = P_L - dPL`),
the shifts `(Q_A' - Q_A, Q_orb' - Q_orb, mu_S' - mu_S)` lock in the exact rigid ratio `4 : 2 : 1`:
- `3 * (Q_A' - Q_A) = 4 * dPL`
- `6 * (Q_orb' - Q_orb) = 4 * dPL`
- `12 * (mu_S' - mu_S) = 4 * dPL`
- `2 * (Q_orb' - Q_orb) = Q_A' - Q_A`
- `4 * (mu_S' - mu_S) = Q_A' - Q_A`. -/
theorem dirac_cavity_cm_recoil_4_2_1_transfer_cleared
    (QA QA' Qorb Qorb' muS muS' PL PL' dPL : R)
    (hPL : 4 * PL = 3 * (1 - QA)) (hPL' : 4 * PL' = 3 * (1 - QA'))
    (hOrb : 2 * Qorb = 1 + QA) (hOrb' : 2 * Qorb' = 1 + QA')
    (hMu : 4 * muS = 1 + QA) (hMu' : 4 * muS' = 1 + QA')
    (hd : PL' = PL - dPL) :
    3 * (QA' - QA) = 4 * dPL ∧
      6 * (Qorb' - Qorb) = 4 * dPL ∧
      12 * (muS' - muS) = 4 * dPL ∧
      2 * (Qorb' - Qorb) = QA' - QA ∧
      4 * (muS' - muS) = QA' - QA := by
  refine ⟨by linear_combination hPL' - hPL - 4 * hd,
    by linear_combination 3 * hOrb' - 3 * hOrb + hPL' - hPL - 4 * hd,
    by linear_combination 3 * hMu' - 3 * hMu + hPL' - hPL - 4 * hd,
    by linear_combination hOrb' - hOrb,
    by linear_combination hMu' - hMu⟩

/-- Exact cleared Goldberger–Treiman discrepancy identity:
if `f_pi * g_piNN * (1 - Delta_GT) = M_N * g_A`, then
`f_pi * g_piNN * Delta_GT = f_pi * g_piNN - M_N * g_A`. -/
theorem goldberger_treiman_discrepancy_cleared (f_pi g_piNN Delta_GT M_N g_A : R)
    (h_gt : f_pi * g_piNN * (1 - Delta_GT) = M_N * g_A) :
    f_pi * g_piNN * Delta_GT = f_pi * g_piNN - M_N * g_A := by
  linear_combination -h_gt

/-- Exact lifetime sensitivity to a microscopic axial shift `g_A' = g_A + dgA`:
from `tau * (1 + 3 g_A²) = C` and `tau' * (1 + 3 (g_A + dgA)²) = C`,
the exact cleared lifetime reduction is
`(tau - tau') * (1 + 3 g_A²) = 3 * tau' * dgA * (2 * g_A + dgA)`. -/
theorem tau_n_exact_shift_from_microscopic_axial_shift (C tau tau' g_A dgA : R)
    (h1 : tau * (1 + 3 * g_A ^ 2) = C)
    (h2 : tau' * (1 + 3 * (g_A + dgA) ^ 2) = C) :
    (tau - tau') * (1 + 3 * g_A ^ 2) = 3 * tau' * dgA * (2 * g_A + dgA) := by
  linear_combination h1 - h2

end CommRingAlgebra

/-! ## §4. Ordered-Ring Non-Circular Exclusion, Axial No-Go & Radiative Closure Theorems -/

section OrderedRingTheorems

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private theorem cube_strict_mono {a b : R} (ha : 0 < a) (hab : a < b) : a ^ 3 < b ^ 3 := by
  have hb : 0 < b := lt_trans ha hab
  have h1 : a ^ 2 < b ^ 2 := by nlinarith
  have h2 : a ^ 3 = a ^ 2 * a := by ring
  have h3 : b ^ 3 = b ^ 2 * b := by ring
  rw [h2, h3]
  have ha2 : 0 < a ^ 2 := by nlinarith
  have hstep1 : a ^ 2 * a < a ^ 2 * b := mul_lt_mul_of_pos_left hab ha2
  have hstep2 : a ^ 2 * b < b ^ 2 * b := mul_lt_mul_of_pos_right h1 hb
  exact lt_trans hstep1 hstep2

private theorem cube_le_iff {a b : R} (ha : 0 < a) (hb : 0 < b) : a ^ 3 ≤ b ^ 3 ↔ a ≤ b := by
  constructor
  · intro h
    rcases le_or_gt a b with hle | hgt
    · exact hle
    · exfalso
      have : b ^ 3 < a ^ 3 := cube_strict_mono hb hgt
      linarith
  · intro h
    rcases eq_or_lt_of_le h with rfl | hlt
    · exact le_rfl
    · exact le_of_lt (cube_strict_mono ha hlt)

/-- Strict `q`-Catalan denominator ordering `3 < [3]_q < [5]_q` and strict alternating contraction
`0 < 1 - 1/(3[3]_q) < 1 - 1/(3[3]_q) + 1/(5[5]_q) < 1` (cleared) for every `q > 1`. -/
theorem qCatalan_strict_contraction_bounds {q qi G_q : R} (hq : q * qi = 1) (h1 : 1 < q)
    (h_lb : 3 * qInt3 q qi - 1 < 3 * qInt3 q qi * G_q)
    (h_ub : 15 * qInt3 q qi * qInt5 q qi * G_q <
        15 * qInt3 q qi * qInt5 q qi - 5 * qInt5 q qi + 3 * qInt3 q qi) :
    (3 < qInt3 q qi ∧ qInt3 q qi < qInt5 q qi) ∧
      (0 < G_q ∧ G_q < 1) ∧
      (4 * G_q < 4) := by
  have hq0 : 0 < q := lt_trans zero_lt_one h1
  have hqi0 : 0 < qi := by nlinarith
  have hqi1 : qi < 1 := by nlinarith
  have hsub : 0 < q - qi := by linarith
  have hids := qInt3_and_qInt5_bulkGap_identities hq
  have hq_sq : bulkGap q qi * (bulkGap q qi + 4) = (q - qi) ^ 2 := by
    unfold bulkGap; linear_combination 4 * hq
  have h3_gt : 3 < qInt3 q qi := by
    rw [hids.1, hq_sq]
    have : 0 < (q - qi) ^ 2 := by nlinarith
    linarith
  have h5_gt : qInt3 q qi < qInt5 q qi := by
    have hq4 : 0 < q ^ 4 := by
      have hq2 : 0 < q ^ 2 := by nlinarith
      have : q ^ 4 = q ^ 2 * q ^ 2 := by ring
      rw [this]; exact mul_pos hq2 hq2
    have hqi4 : 0 < qi ^ 4 := by
      have hqi2 : 0 < qi ^ 2 := by nlinarith
      have : qi ^ 4 = qi ^ 2 * qi ^ 2 := by ring
      rw [this]; exact mul_pos hqi2 hqi2
    linarith [hids.2.1]
  have hq3_pos : 0 < qInt3 q qi := by linarith
  have hq5_pos : 0 < qInt5 q qi := by linarith
  have hG_pos : 0 < G_q := by nlinarith
  have h_gap : 3 * qInt3 q qi < 5 * qInt5 q qi := by linarith
  have h_prod_pos : 0 < 15 * qInt3 q qi * qInt5 q qi := by nlinarith
  have hG_lt1 : G_q < 1 := by nlinarith
  exact ⟨⟨h3_gt, h5_gt⟩, ⟨hG_pos, hG_lt1⟩, by linarith⟩

/-- **Exact `N47` Kepler FCC Bag-Wall Non-Overlap Criterion (Zero CODATA Magnetic Moment Input):**
From the cleared packing law `81 * rho³ * eta_bag * lpi³ = 192 * (mpR * mu_pi)³ * eta_K * lpi³`
with `rho > 0, lpi > 0, eta_K > 0, mpR > 0, mu_pi > 0`:
1. `eta_bag ≤ eta_K ↔ 4 * mpR * mu_pi ≤ 3 * rho` (exact non-overlapping bag-wall equivalence);
2. `eta_bag < eta_K ↔ 4 * mpR * mu_pi < 3 * rho`;
3. `eta_K < eta_bag ↔ 3 * rho < 4 * mpR * mu_pi`. -/
theorem n47_kepler_fcc_packing_criterion_iff
    (eta_bag eta_K rho mpR mu_pi lpi : R)
    (h_rho : 0 < rho) (h_mpR : 0 < mpR) (h_mupi : 0 < mu_pi) (h_lpi : 0 < lpi) (h_K : 0 < eta_K)
    (h_law : 81 * rho ^ 3 * eta_bag * lpi ^ 3 = 192 * (mpR * mu_pi) ^ 3 * eta_K * lpi ^ 3) :
    (eta_bag ≤ eta_K ↔ 4 * mpR * mu_pi ≤ 3 * rho) ∧
      (eta_bag < eta_K ↔ 4 * mpR * mu_pi < 3 * rho) ∧
      (eta_K < eta_bag ↔ 3 * rho < 4 * mpR * mu_pi) := by
  have hl3 : 0 < lpi ^ 3 := by
    have hl2 : 0 < lpi ^ 2 := by nlinarith
    have : lpi ^ 3 = lpi ^ 2 * lpi := by ring
    rw [this]; exact mul_pos hl2 h_lpi
  have hcancel : 3 * (27 * rho ^ 3 * eta_bag - 64 * (mpR * mu_pi) ^ 3 * eta_K) * lpi ^ 3 = 0 := by
    linarith
  have hlaw' : (3 * rho) ^ 3 * eta_bag = (4 * mpR * mu_pi) ^ 3 * eta_K := by
    rcases mul_eq_zero.mp hcancel with h0 | h0
    · linarith
    · linarith
  have h3r : 0 < 3 * rho := by linarith
  have h4m : 0 < 4 * mpR * mu_pi := mul_pos (by linarith) h_mupi
  have h3r3 : 0 < (3 * rho) ^ 3 := by
    have : (3 * rho) ^ 3 = (3 * rho) ^ 2 * (3 * rho) := by ring
    rw [this]; exact mul_pos (by nlinarith) h3r
  have h_le : eta_bag ≤ eta_K ↔ 4 * mpR * mu_pi ≤ 3 * rho := by
    rw [← cube_le_iff h4m h3r]
    constructor
    · intro hle
      have : (3 * rho) ^ 3 * eta_bag ≤ (3 * rho) ^ 3 * eta_K :=
        mul_le_mul_of_nonneg_left hle (le_of_lt h3r3)
      nlinarith
    · intro hle
      have : (4 * mpR * mu_pi) ^ 3 * eta_K ≤ (3 * rho) ^ 3 * eta_K :=
        mul_le_mul_of_nonneg_right hle (le_of_lt h_K)
      nlinarith
  have h_lt : eta_bag < eta_K ↔ 4 * mpR * mu_pi < 3 * rho := by
    constructor
    · intro hlt
      rcases lt_or_ge (4 * mpR * mu_pi) (3 * rho) with h | hge
      · exact h
      · exfalso
        have h1 : (3 * rho) ^ 3 ≤ (4 * mpR * mu_pi) ^ 3 := (cube_le_iff h3r h4m).mpr hge
        have h2 : (3 * rho) ^ 3 * eta_K ≤ (4 * mpR * mu_pi) ^ 3 * eta_K :=
          mul_le_mul_of_nonneg_right h1 (le_of_lt h_K)
        have h3 : (3 * rho) ^ 3 * eta_bag < (3 * rho) ^ 3 * eta_K :=
          mul_lt_mul_of_pos_left hlt h3r3
        linarith
    · intro hlt
      have h1 : (4 * mpR * mu_pi) ^ 3 < (3 * rho) ^ 3 := cube_strict_mono h4m hlt
      have h2 : (4 * mpR * mu_pi) ^ 3 * eta_K < (3 * rho) ^ 3 * eta_K :=
        mul_lt_mul_of_pos_right h1 h_K
      nlinarith
  have h_gt : eta_K < eta_bag ↔ 3 * rho < 4 * mpR * mu_pi := by
    constructor
    · intro hgt
      rcases lt_or_ge (3 * rho) (4 * mpR * mu_pi) with h | hge
      · exact h
      · exfalso
        have : eta_bag ≤ eta_K := h_le.mpr hge
        linarith
    · intro hgt
      rcases lt_or_ge eta_K eta_bag with h | hge
      · exact h
      · exfalso
        have : 4 * mpR * mu_pi ≤ 3 * rho := h_le.mp hge
        linarith
  exact ⟨h_le, h_lt, h_gt⟩

/-- **Non-Circular Structural Dichotomy: `R_Bor` Admitted, `R_4` Excluded by `N47` Kepler FCC Ceiling:**
Whenever `4 * mpR_Bor * mu_pi < 3 * rho < 16 * mu_pi` (holding on pure-QOU `m_pi / M_p`,
`M_p R_Bor = 4 G_q(q₀)`, and MIT `1s_{1/2}` `rho`), `R_Bor` strictly satisfies the Kepler FCC
non-overlap ceiling (`eta_Bor < eta_K`) while classical `R_4` (`M_p R_4 = 4`) strictly violates it
(`eta_K < eta_R4`). The hypothesis `3 * rho < 16 * mu_pi` holds when `R` is the rms radius and fails
when `R` is the bag wall (`rho = 1`), which is how the F20 probe uses it. -/
theorem n47_kepler_admits_rBor_and_excludes_r4
    (eta_Bor eta_R4 eta_K rho mpR_Bor mu_pi lpi : R)
    (h_rho : 0 < rho) (h_mpR : 0 < mpR_Bor) (h_mupi : 0 < mu_pi) (h_lpi : 0 < lpi) (h_K : 0 < eta_K)
    (h_law_Bor : 81 * rho ^ 3 * eta_Bor * lpi ^ 3 = 192 * (mpR_Bor * mu_pi) ^ 3 * eta_K * lpi ^ 3)
    (h_law_R4 : 81 * rho ^ 3 * eta_R4 * lpi ^ 3 = 192 * (4 * mu_pi) ^ 3 * eta_K * lpi ^ 3)
    (h_Bor_lt : 4 * mpR_Bor * mu_pi < 3 * rho)
    (h_R4_gt : 3 * rho < 16 * mu_pi) :
    eta_Bor < eta_K ∧ eta_K < eta_R4 ∧ eta_Bor < eta_R4 := by
  have hBor := (n47_kepler_fcc_packing_criterion_iff eta_Bor eta_K rho mpR_Bor mu_pi lpi
    h_rho h_mpR h_mupi h_lpi h_K h_law_Bor).2.1.mpr h_Bor_lt
  have hR4_arg : 3 * rho < 4 * 4 * mu_pi := by linarith
  have hR4 := (n47_kepler_fcc_packing_criterion_iff eta_R4 eta_K rho 4 mu_pi lpi
    h_rho (by norm_num) h_mupi h_lpi h_K h_law_R4).2.2.mpr hR4_arg
  exact ⟨hBor, hR4, lt_trans hBor hR4⟩

/-- **UNCONDITIONAL 64-Dim `SU(6)` 1-Pion-Loop `N + Delta(1232)` Axial Quenching No-Go Theorem:**
For EVERY ordered commutative ring, ANY positive pion-cloud coupling `P₀ > 0`, and ANY positive
Cauchy–Schwarz pion-loop integrals `K_N > 0`, `K_D > 0`, `K_ND² ≤ K_N * K_D`:
1. `0 < 25 K_N - 32 K_ND + 16 K_D` strictly;
2. `su6AxialLoopNum225 P₀ K_N K_ND K_D < su6AxialLoopDen225 P₀ K_N K_D` strictly!
Therefore static one-pion-loop `N + Delta(1232)` dressing **UNCONDITIONALLY QUENCHES `g_A`**
(`g_A^{1-pion-loop} < g_A^{(0)}`) for every bag radius `R`, form factor `u(k)`, and `Delta M_Delta ≥ 0`,
and can NEVER generate a positive `+delta g_A > 0` shift. -/
theorem su6_64dim_one_pion_loop_axial_quenching_nogo
    (P0 KN KND KD : R)
    (hP : 0 < P0) (hKN : 0 < KN) (hKD : 0 < KD) (hCS : KND ^ 2 ≤ KN * KD) :
    0 < 25 * KN - 32 * KND + 16 * KD ∧
      su6AxialLoopNum225 P0 KN KND KD < su6AxialLoopDen225 P0 KN KD := by
  have hids := su6_axial_pion_loop_defect_and_sos_completion P0 KN KND KD
  have h_sq_nonneg : 0 ≤ (25 * KN - 16 * KND) ^ 2 := by nlinarith
  have h_prod_pos : 0 < 144 * KN * KD := by nlinarith [mul_pos hKN hKD]
  have h_cs_nonneg : 0 ≤ 256 * (KN * KD - KND ^ 2) := by linarith
  have h_rhs_pos : 0 < 25 * KN * (25 * KN - 32 * KND + 16 * KD) := by
    rw [hids.2]
    linarith
  have h25KN_pos : 0 < 25 * KN := by linarith
  have hQ_pos : 0 < 25 * KN - 32 * KND + 16 * KD := by nlinarith
  have h_diff_neg : su6AxialLoopNum225 P0 KN KND KD - su6AxialLoopDen225 P0 KN KD < 0 := by
    rw [hids.1]
    have : 0 < 8 * P0 * (25 * KN - 32 * KND + 16 * KD) := mul_pos (by linarith) hQ_pos
    linarith
  exact ⟨hQ_pos, by linarith⟩

/-- **Strict Positivity of QOU Axial Born Radiative Dressing & Strict `tau_n` Reduction:**
For every `0 < g_A` with `g_A² < 6` and `a2pi > 0`:
1. `0 < c_A - c_V` strictly;
2. `g_A < lambda_* = g_A * (1 + a2pi * (c_A - c_V))` strictly;
3. `tau_dressed < tau_bare` strictly! -/
theorem axial_born_radiative_dressing_raises_gA_and_lowers_tau_n
    (g_A c_V c_A a2pi lam C tau_bare tau_dressed : R)
    (hg : 0 < g_A) (hg6 : g_A ^ 2 < 6) (ha : 0 < a2pi) (hC : 0 < C)
    (hV : 4 * c_V = 3 * g_A) (hA : 4 * g_A * c_A = 18)
    (hlam : lam = g_A * (1 + a2pi * (c_A - c_V)))
    (h1 : tau_bare * (1 + 3 * g_A ^ 2) = C)
    (h2 : tau_dressed * (1 + 3 * lam ^ 2) = C) :
    0 < c_A - c_V ∧ g_A < lam ∧ tau_dressed < tau_bare := by
  have hdiff_eq := axial_born_radiative_difference_cleared g_A c_V c_A hV hA
  have h4g : 0 < 4 * g_A := by linarith
  have h3_6 : 0 < 3 * (6 - g_A ^ 2) := by linarith
  have hc_pos : 0 < c_A - c_V := by nlinarith
  have hshift : 0 < g_A * (a2pi * (c_A - c_V)) := mul_pos hg (mul_pos ha hc_pos)
  have hgt : g_A < lam := by
    have : lam - g_A = g_A * (a2pi * (c_A - c_V)) := by rw [hlam]; ring
    linarith
  have hdg : 0 < lam - g_A := by linarith
  have hsum : g_A + (lam - g_A) = lam := by ring
  have h2' : tau_dressed * (1 + 3 * (g_A + (lam - g_A)) ^ 2) = C := by
    rw [hsum]
    exact h2
  have h_tau_eq := tau_n_exact_shift_from_microscopic_axial_shift C tau_bare tau_dressed g_A (lam - g_A) h1 h2'
  have hden1 : 0 < 1 + 3 * g_A ^ 2 := by nlinarith
  have hden2 : 0 < 1 + 3 * lam ^ 2 := by nlinarith
  have htd_pos : 0 < tau_dressed := by nlinarith
  have hfac_pos : 0 < 3 * tau_dressed * (lam - g_A) * (2 * g_A + (lam - g_A)) := by
    have h2g : 0 < 2 * g_A + (lam - g_A) := by linarith
    exact mul_pos (mul_pos (mul_pos (by norm_num) htd_pos) hdg) h2g
  have htau_lt : tau_dressed < tau_bare := by nlinarith
  exact ⟨hc_pos, hgt, htau_lt⟩

/-- **Strict Dirac-Cavity CM-Recoil `4 : 2 : 1` Positive Transfer Bounds:**
Any strictly positive reduction `dPL > 0` in the spurious lower-component probability `P_L`
strictly increases `Q_A`, `Q_orb`, and `mu_S` in exact ratio `4 : 2 : 1`
(`3 (Q_A' - Q_A) = 4 dPL > 0`, `3 (Q_orb' - Q_orb) = 2 dPL > 0`, `3 (mu_S' - mu_S) = dPL > 0`). -/
theorem dirac_cavity_cm_recoil_strict_positive_transfer
    (QA QA' Qorb Qorb' muS muS' PL PL' dPL : R)
    (hPL : 4 * PL = 3 * (1 - QA)) (hPL' : 4 * PL' = 3 * (1 - QA'))
    (hOrb : 2 * Qorb = 1 + QA) (hOrb' : 2 * Qorb' = 1 + QA')
    (hMu : 4 * muS = 1 + QA) (hMu' : 4 * muS' = 1 + QA')
    (hd : PL' = PL - dPL) (hpos : 0 < dPL) :
    QA < QA' ∧ Qorb < Qorb' ∧ muS < muS' ∧
      3 * (Qorb' - Qorb) = 2 * dPL ∧ 3 * (muS' - muS) = dPL := by
  have hcl := dirac_cavity_cm_recoil_4_2_1_transfer_cleared QA QA' Qorb Qorb' muS muS' PL PL' dPL
    hPL hPL' hOrb hOrb' hMu hMu' hd
  refine ⟨by linarith [hcl.1], by linarith [hcl.2.1], by linarith [hcl.2.2.1],
    by linarith [hcl.2.1], by linarith [hcl.2.2.1]⟩

/-- **Goldberger–Treiman Discrepancy Strict Sign Equivalence:**
With `f_pi > 0` and `g_piNN > 0`, `0 < Delta_GT ↔ M_N * g_A < f_pi * g_piNN`. -/
theorem goldberger_treiman_discrepancy_pos_iff (f_pi g_piNN Delta_GT M_N g_A : R)
    (hf : 0 < f_pi) (hg : 0 < g_piNN)
    (h_gt : f_pi * g_piNN * (1 - Delta_GT) = M_N * g_A) :
    0 < Delta_GT ↔ M_N * g_A < f_pi * g_piNN := by
  have hcl := goldberger_treiman_discrepancy_cleared f_pi g_piNN Delta_GT M_N g_A h_gt
  have hfg : 0 < f_pi * g_piNN := mul_pos hf hg
  constructor
  · intro hD
    have : 0 < f_pi * g_piNN * Delta_GT := mul_pos hfg hD
    linarith
  · intro hlt
    nlinarith

end OrderedRingTheorems

/-! ## §5. Honest `§3b-cond` Open-Boundary Premise (`fake_retirements = 0`, Zero Global Instances) -/

/-- Honest `§3b-cond` open-boundary premise for the two residual atoms of Free Factor `F20`
(ZERO global instances; `F20` stays OPEN, `fake_retirements = 0`):

1. **Atom 1 (`R_Bor` vs `R_4`):** an open choice, not derived. `n47_kepler_admits_rBor_and_excludes_r4`
   excludes `R_4` only when `M_p R` is the rms radius; with `R` the bag wall, as in the F20 probe,
   both radii satisfy the ceiling.
2. **Atom 2 (Microscopic `g_A` & `tau_n`):**
   - `su6_64dim_one_pion_loop_axial_quenching_nogo` rules out static `N + Delta(1232)` one-pion
     loops as a positive axial shift (`g_A^{1-pion-loop} < g_A^{(0)}` ALWAYS).
   - `axial_born_radiative_dressing_raises_gA_and_lowers_tau_n` lifts Borromean `g_A^{CB}` by
     `+0.3027%` (`1.26562 -> 1.26945`, `-4.45 s` in `tau_n`), while `lambda_*^{qCG} = 1.27274`
     sits at `881.58..882.00 s`.
   - What remains strictly open (zero instances supplied): a first-principles QOU microscopic
     derivation of the residual `+0.209%` (`lambda_*^{qCG}`) / `+0.466%` (`lambda_*^{CB}`) axial
     shift (equivalent to `0.69%..1.54%` of the static lower-component fraction `P_L` under CM recoil
     or beyond-Born `Delta_R^A - Delta_R^V` inner radiative matching) needed to bring `tau_n` within
     `1 sigma` of PDG Bottle `878.4 ± 0.5 s`. -/
structure F20MicroscopicAxialAndRadiusPremise (R : Type*) [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] where
  mpR_Bor : R
  mu_pi : R
  rho_MIT : R
  g_A_dressed : R
  delta_gA_residual : R
  h_rho_pos : 0 < rho_MIT
  h_mpR_pos : 0 < mpR_Bor
  h_mupi_pos : 0 < mu_pi
  h_kepler_Bor : 4 * mpR_Bor * mu_pi < 3 * rho_MIT
  h_kepler_R4_fail : 3 * rho_MIT < 16 * mu_pi
  h_gA_pos : 0 < g_A_dressed
  h_dgA_pos : 0 < delta_gA_residual

/-- Conditional closure consequence: under `F20MicroscopicAxialAndRadiusPremise`, any strictly
positive residual microscopic axial shift `delta_gA_residual > 0` strictly lowers `tau_n` from
the Born-dressed pure-QOU lifetime toward the bottle window while `R_Bor` strictly obeys the
`N47` Kepler FCC bag-packing ceiling. -/
theorem f20_conditional_residual_axial_closure {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    (P : F20MicroscopicAxialAndRadiusPremise R)
    (C tau_dressed tau_closed : R) (hC : 0 < C)
    (h1 : tau_dressed * (1 + 3 * P.g_A_dressed ^ 2) = C)
    (h2 : tau_closed * (1 + 3 * (P.g_A_dressed + P.delta_gA_residual) ^ 2) = C) :
    P.mpR_Bor < 4 ∧ tau_closed < tau_dressed := by
  have h_mpR_lt4 : P.mpR_Bor < 4 := by
    have : 4 * P.mpR_Bor * P.mu_pi < 16 * P.mu_pi := lt_trans P.h_kepler_Bor P.h_kepler_R4_fail
    nlinarith [P.h_mupi_pos]
  have h_eq := tau_n_exact_shift_from_microscopic_axial_shift C tau_dressed tau_closed
    P.g_A_dressed P.delta_gA_residual h1 h2
  have hden1 : 0 < 1 + 3 * P.g_A_dressed ^ 2 := by nlinarith [P.h_gA_pos]
  have hden2 : 0 < 1 + 3 * (P.g_A_dressed + P.delta_gA_residual) ^ 2 := by
    nlinarith [P.h_gA_pos, P.h_dgA_pos]
  have htc : 0 < tau_closed := by nlinarith
  have hfac : 0 < 3 * tau_closed * P.delta_gA_residual * (2 * P.g_A_dressed + P.delta_gA_residual) := by
    have hsum : 0 < 2 * P.g_A_dressed + P.delta_gA_residual := by linarith [P.h_gA_pos, P.h_dgA_pos]
    exact mul_pos (mul_pos (mul_pos (by norm_num) htc) P.h_dgA_pos) hsum
  exact ⟨h_mpR_lt4, by nlinarith⟩

end QOU.Nuclear.F20MicroscopicAxialChargeAndBorromeanRadiusBridge
