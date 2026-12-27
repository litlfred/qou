/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import QOU.StandardModel.F2F6BringCeilingAndDoubletSeesaw
import QOU.StandardModel.QouQk25KR14F19ReconciliationBridge

/-!
# Active Root `N70` — Bring-Surface Tower Ceiling, Magic-Chamber Stability & Majorana `Δ(B-L) = 2` Parity Bridge

Pure ring-first Stage-`T2` formalization over `[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0 sorry`, `0` custom axioms, `0` `[Field]`,
`0` `ℝ`/`ℂ`/`ℚ`, `0` `Matrix`, `0` `Classical`, `0` `by_contra`, `0` empirical literals,
`fake_retirements = 0`, `fitted_parameters = 0`, `selected = "none"`) attacking Active Top-Level
Independent Root **`N70`** and the three open derivation targets of `#19238` §4.7 under
gauge-consistent Option A (`M_4C = M_U > M_R`):

1. **`n70_bring_denom_sweedler_factorization_and_low_rung_polynomials`:**
   Proves the exact universal factorization `D_k(q, qi) = 1 - w(q) q^(k - 1)` for every `k ≥ 1`
   (`w(q) = q² - 1`), locking the first three critical roots `D_k(q_crit(k)) = 0` to exact
   algebraic equations: `q² = 2` (`k = 1`, `√2`), `q³ - q - 1 = 0` (`k = 2`, plastic constant `ρ`),
   and `q⁴ - q² - 1 = 0` (`k = 3`, `√φ`).
2. **`n70_bring_critical_root_strict_antitonicity`:**
   Proves strict antitonicity of `D_k(q, qi)` in `q > 1` for every `k ≥ 1`, strict monotonic
   descent of critical roots `q_crit(k₂) < q_crit(k₁)` for every `1 ≤ k₁ < k₂`, and the exact
   sign equivalence `0 < D_k(q, qi) ↔ q < q_crit(k)`.
3. **`n70_nuclear_magic_chamber_and_calibration_stability_separation`:**
   Exact ring-first stability classification against the `7/7` nuclear magic chamber
   `q ∈ (1.10417, 1.11793)` (`#19278`):
   - `k ≤ 13`: `D₁₃(111793/10⁵) > 0` (pole-safe across the ENTIRE `7/7` magic chamber);
   - `k = 14`: `D₁₄(111493/10⁵) > 0` and `D₁₄(111494/10⁵) < 0` (`q_crit(14) ∈ (1.11493, 1.11494)`
     sits inside the upper `21.7%` of the chamber, `+4,466 ppm` above `q₀`);
   - `k = 15`: `D₁₅(1109979/10⁶) > 0` and `D₁₅(1109980/10⁶) < 0` (`q_crit(15) ∈ (1.109979, 1.109980)`
     sits just `+0.884 ppm` above `q₀`, failing under any `≥ 1 ppm` upward shift);
   - `k = 16`: `D₁₆(110550/10⁵) > 0` and `D₁₆(110551/10⁵) < 0` (`q_crit(16) ∈ (1.10550, 1.10551)`
     sits inside the lower chamber below `q₀`, `-4,034 ppm`).
4. **`n70_majorana_bilinear_bar_parity_dichotomy` (Brutal Honesty on `Δ(B-L) = 2`):**
   - **Positive half:** If a Majorana threshold scale `M_R` factors as a bilinear square of a
     single-charge (`Δ(B-L) = 1`) half-rung amplitude (`A_R · w^m = M_Z`, `M_R · M_Z = A_R²`),
     then `M_R · w^(2m) = M_Z` forces EVEN `k_R = 2 m` with strictly positive `N32` bar-sign `+1`
     *without* invoking the gauge-contradicted `F19` geometric mean `M_4C² = M_Z M_R`!
   - **Negative / Honesty half:** For EVERY `k : ℕ` (including odd `k = 15`), the physical
     mass-squared power `w(q)^(2k)` is identically bar-even (`w(qi)^(2k) = qi^(4k) w(q)^(2k)`),
     and the discrete Majorana chiral phase `s = -1` (`N_R ↦ i N_R`, `s² = 1`) absorbs the odd
     bar-sign flip `w(qi)^(2m+1) = -(qi^(4m+2) w(q)^(2m+1))` identically! Hence CPT / `M_R²`
     bar-invariance alone does NOT exclude odd `k_R = 15`; forcing even `k_R = 2 m` genuinely
     requires the explicit bilinear half-rung factorization premise (`MajoranaBilinearDoublingPremise`).
5. **`n70_optionA_consistent_hierarchy_all_rungs_12_to_16`:**
   Proves strict monotonicity of `(L_UV, L_tot)` across `k_R ∈ {12, 13, 14, 15, 16}` and that
   whenever `0 < L_UV(16)`, ALL FIVE rungs satisfy gauge-consistent Option A (`M_Z < M_R < M_4C = M_U`).
6. **`n70_typeI_and_d5_seesaw_per_rung_scaling`:**
   Proves exact per-rung Type-I seesaw scaling `m_ν(k+1) = w · m_ν(k) < m_ν(k)` and exact `d = 5`
   doublet-seesaw shift `w · m_ν^{(d5)}(k) = m_ν^{(I)}(k)` (`k_med = k + 1`).
7. **`n70_majorana_even_vs_odd_ceiling_separation` & `N70MajoranaOptionAPremise` (`§3b-cond`, zero
   global instances) & `n70_bring_tower_and_majorana_parity_capstone`.**

-- Ref: [leitner2026-qk25] docs/audits/2026-12-25-qou-qk25-kr14-f19-reconciliation.md (#19271).
-- Ref: [leitner2026-n70] folio/quantum-observable-universe/introduction/intro-named-choices.md (N70, F2).
-/

set_option autoImplicit false

namespace QOU.StandardModel.N70BringTowerCeilingAndMajoranaParityBridge

open QOU.StandardModel.F2F6BringCeilingAndDoubletSeesaw
open QOU.StandardModel.QouQk25KR14F19ReconciliationBridge

/-! ## §0. Pure `[CommRing R]` Factorization, Low-Rung Algebraic Roots & Majorana Bilinear Parity -/

section PureCommRing

variable {R : Type*} [CommRing R]

/-- **Theorem 1 (`n70_bring_denom_sweedler_factorization_and_low_rung_polynomials`):**
Over every `[CommRing R]` with `q * qi = 1`:
1. Universal Sweedler-step factorization: for every `n : ℕ`,
   `bringDenom q qi (n + 1) = 1 - sweedlerStep q * q ^ n`;
2. Exact low-rung algebraic root polynomials:
   - `bringDenom q qi 1 = 0 ↔ q ^ 2 = 2` (`√2`),
   - `bringDenom q qi 2 = 0 ↔ q ^ 3 - q - 1 = 0` (plastic constant `ρ`),
   - `bringDenom q qi 3 = 0 ↔ q ^ 4 - q ^ 2 - 1 = 0` (`√φ`). -/
theorem n70_bring_denom_sweedler_factorization_and_low_rung_polynomials
    {q qi : R} (hinv : q * qi = 1) :
    (∀ n : ℕ, bringDenom q qi (n + 1) = 1 - sweedlerStep q * q ^ n) ∧
    (bringDenom q qi 1 = 0 ↔ q ^ 2 = 2) ∧
    (bringDenom q qi 2 = 0 ↔ q ^ 3 - q - 1 = 0) ∧
    (bringDenom q qi 3 = 0 ↔ q ^ 4 - q ^ 2 - 1 = 0) := by
  have hfac : ∀ n : ℕ, bringDenom q qi (n + 1) = 1 - sweedlerStep q * q ^ n := by
    intro n
    unfold bringDenom sweedlerStep
    rw [pow_succ]
    linear_combination q ^ n * hinv
  have h1 : bringDenom q qi 1 = 0 ↔ q ^ 2 = 2 := by
    rw [hfac 0]; unfold sweedlerStep
    constructor
    · intro h; linear_combination -h
    · intro h; linear_combination -h
  have h2 : bringDenom q qi 2 = 0 ↔ q ^ 3 - q - 1 = 0 := by
    rw [hfac 1]; unfold sweedlerStep
    constructor
    · intro h; linear_combination -h
    · intro h; linear_combination -h
  have h3 : bringDenom q qi 3 = 0 ↔ q ^ 4 - q ^ 2 - 1 = 0 := by
    rw [hfac 2]; unfold sweedlerStep
    constructor
    · intro h; linear_combination -h
    · intro h; linear_combination -h
  exact ⟨hfac, h1, h2, h3⟩

/-- **Theorem 4 (`n70_majorana_bilinear_bar_parity_dichotomy`):**
Exact algebraic resolution of `#19238` §4.7 Target (i) (`Δ(B-L) = 2` Majorana bilinear parity)
over every `[CommRing R]` with `q * qi = 1`:
1. **Bilinear half-rung doubling (gauge-consistent replacement for withdrawn `F19`):**
   If a single-charge (`Δ(B-L) = 1`) amplitude `A_R` sits at rung `m` (`A_R * w^m = M_Z`) and
   the Majorana scale `M_R` is its bilinear square (`M_R * M_Z = A_R²`), then
   `M_Z * (M_R * w^(2m) - M_Z) = 0` (locking `k_R = 2 m` even!) and `w(qi)^(2m) = qi^(4m) * w(q)^(2m)`
   (uniform bar-sign `+1`);
2. **Honesty / CPT obstruction against ruling out odd `k = 15` without bilinear doubling:**
   - For EVERY `k : ℕ` (both even AND odd, including `k = 15`), the physical mass-squared Sweedler
     power `w(q)^(2k)` is identically bar-sign-preserving: `w(qi)^(2k) = qi^(4k) * w(q)^(2k)`;
   - Under the discrete Majorana chiral phase `s = -1` (`N_R ↦ i N_R`, `s² = 1`), the odd bar-sign
     flip of `w(qi)^(2m+1) = -(qi^(4m+2) * w(q)^(2m+1))` is absorbed identically:
     `s * w(qi)^(2m+1) = qi^(4m+2) * w(q)^(2m+1)`!
Hence CPT / `M_R²` bar-invariance alone does NOT exclude odd `k_R = 15`; evenness genuinely
requires adopting the bilinear half-rung doubling premise. -/
theorem n70_majorana_bilinear_bar_parity_dichotomy
    {q qi MZ AR MR : R} (hinv : q * qi = 1) (m k : ℕ)
    (hAR : AR * sweedlerStep q ^ m = MZ) (hBil : MR * MZ = AR ^ 2) :
    -- (1) Bilinear doubling locks M_R to even rung 2 m with bar-sign +1
    (MZ * (MR * sweedlerStep q ^ (2 * m) - MZ) = 0 ∧
      sweedlerStep qi ^ (2 * m) = qi ^ (4 * m) * sweedlerStep q ^ (2 * m)) ∧
    -- (2) Physical mass-squared w^(2k) is bar-even for ALL k (including odd k = 15)
    (sweedlerStep qi ^ (2 * k) = qi ^ (4 * k) * sweedlerStep q ^ (2 * k)) ∧
    -- (3) Discrete Majorana phase s = -1 absorbs the odd bar-sign flip identically
    ((-1 : R) ^ 2 = 1 ∧
      (-1 : R) * sweedlerStep qi ^ (2 * m + 1) = qi ^ (4 * m + 2) * sweedlerStep q ^ (2 * m + 1)) := by
  have hbar_m := qou_qk25_bar_involution_fixes_at_most_parity hinv m
  have hbar_k := qou_qk25_bar_involution_fixes_at_most_parity hinv k
  have hdoub : MZ * (MR * sweedlerStep q ^ (2 * m) - MZ) = 0 := by
    have hpow : sweedlerStep q ^ (2 * m) = (sweedlerStep q ^ m) ^ 2 := by
      rw [mul_comm, pow_mul]
    calc
      MZ * (MR * sweedlerStep q ^ (2 * m) - MZ)
          = (MR * MZ) * (sweedlerStep q ^ m) ^ 2 - MZ ^ 2 := by rw [hpow]; ring
      _ = AR ^ 2 * (sweedlerStep q ^ m) ^ 2 - MZ ^ 2 := by rw [hBil]
      _ = (AR * sweedlerStep q ^ m) ^ 2 - MZ ^ 2 := by ring
      _ = MZ ^ 2 - MZ ^ 2 := by rw [hAR]
      _ = 0 := by ring
  have hphase : (-1 : R) * sweedlerStep qi ^ (2 * m + 1) =
      qi ^ (4 * m + 2) * sweedlerStep q ^ (2 * m + 1) := by
    rw [hbar_m.2.2]
    ring
  exact ⟨⟨hdoub, hbar_m.2.1⟩, hbar_k.2.1, ⟨by ring, hphase⟩⟩

end PureCommRing

/-! ## §1. Ordered-Ring Critical-Root Antitonicity, Magic-Chamber Stability & Option A Scaling -/

section OrderedBringTower

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma pow_pos_of_pos {a : R} (ha : 0 < a) : ∀ n : ℕ, 0 < a ^ n
  | 0 => by simp [zero_lt_one]
  | n + 1 => by rw [pow_succ]; exact mul_pos (pow_pos_of_pos ha n) ha

private lemma pow_nonneg_of_nonneg {a : R} (ha : 0 ≤ a) : ∀ n : ℕ, 0 ≤ a ^ n
  | 0 => by simp
  | n + 1 => by rw [pow_succ]; exact mul_nonneg (pow_nonneg_of_nonneg ha n) ha

private lemma pow_le_pow_of_le {a b : R} (ha : 0 ≤ a) (hab : a ≤ b) :
    ∀ n : ℕ, a ^ n ≤ b ^ n
  | 0 => by simp
  | n + 1 => by
    have ih := pow_le_pow_of_le ha hab n
    have han := pow_nonneg_of_nonneg ha n
    rw [pow_succ, pow_succ]
    exact le_trans (mul_le_mul_of_nonneg_right ih ha)
      (mul_le_mul_of_nonneg_left hab (le_trans han ih))

private lemma pow_lt_pow_of_lt {a b : R} (ha : 0 < a) (hab : a < b) :
    ∀ n : ℕ, a ^ (n + 1) < b ^ (n + 1)
  | 0 => by simpa using hab
  | n + 1 => by
    have ih := pow_lt_pow_of_lt ha hab n
    have hb : 0 < b := lt_trans ha hab
    have han : 0 < a ^ (n + 1) := pow_pos_of_pos ha (n + 1)
    rw [pow_succ a (n + 1), pow_succ b (n + 1)]
    exact lt_trans (mul_lt_mul_of_pos_right ih ha) (mul_lt_mul_of_pos_left hab (lt_trans han ih))

private lemma pow_strict_mono_exp {q : R} (hq1 : 1 < q) :
    ∀ {a b : ℕ}, a < b → q ^ a < q ^ b := by
  intro a b hab
  have hq0 : 0 < q := lt_trans zero_lt_one hq1
  induction b with
  | zero => omega
  | succ n ih =>
    have hstep : q ^ n < q ^ (n + 1) := by
      rw [pow_succ]
      have hqn := pow_pos_of_pos hq0 n
      have hmul : q ^ n * 1 < q ^ n * q := mul_lt_mul_of_pos_left hq1 hqn
      simpa using hmul
    rcases Nat.lt_succ_iff_lt_or_eq.mp hab with hlt | rfl
    · exact lt_trans (ih hlt) hstep
    · exact hstep

/-- Strict antitonicity of `D_k(q, qi)` in `q > 1` for every `k ≥ 1`. -/
private lemma bringDenom_strict_anti_in_q
    {q1 qi1 q2 qi2 : R} (hinv1 : q1 * qi1 = 1) (hinv2 : q2 * qi2 = 1)
    (hq1 : 1 < q1) (hlt : q1 < q2) (n : ℕ) :
    bringDenom q2 qi2 (n + 1) < bringDenom q1 qi1 (n + 1) := by
  have hf1 := (n70_bring_denom_sweedler_factorization_and_low_rung_polynomials hinv1).1 n
  have hf2 := (n70_bring_denom_sweedler_factorization_and_low_rung_polynomials hinv2).1 n
  rw [hf1, hf2]
  have hq1p : 0 < q1 := lt_trans zero_lt_one hq1
  have hq2p : 0 < q2 := lt_trans hq1p hlt
  have hw1_pos : 0 < sweedlerStep q1 := by
    unfold sweedlerStep
    have h1 : 1 * 1 < q1 * q1 := lt_trans (mul_lt_mul_of_pos_right hq1 zero_lt_one)
      (mul_lt_mul_of_pos_left hq1 hq1p)
    rw [← sq] at h1
    linarith
  have hw_lt : sweedlerStep q1 < sweedlerStep q2 := by
    unfold sweedlerStep
    have hsq : q1 ^ 2 < q2 ^ 2 := pow_lt_pow_of_lt hq1p hlt 1
    linarith
  have hpow_le : q1 ^ n ≤ q2 ^ n := pow_le_pow_of_le (le_of_lt hq1p) (le_of_lt hlt) n
  have hq1n_pos : 0 < q1 ^ n := pow_pos_of_pos hq1p n
  have hq2n_pos : 0 < q2 ^ n := pow_pos_of_pos hq2p n
  have hprod : sweedlerStep q1 * q1 ^ n < sweedlerStep q2 * q2 ^ n :=
    lt_of_le_of_lt (mul_le_mul_of_nonneg_left hpow_le (le_of_lt hw1_pos))
      (mul_lt_mul_of_pos_right hw_lt hq2n_pos)
  linarith

/-- **Theorem 2 (`n70_bring_critical_root_strict_antitonicity`):**
Over every ordered commutative ring:
1. For every rung `k = n + 1 ≥ 1`, `D_k(q, qi)` is strictly decreasing in `q > 1`;
2. **Exact Critical-Root Strict Descent:** For any `1 ≤ k₁ < k₂` and critical roots `r₁, r₂ > 1`
   satisfying `D_{k₁}(r₁, r₁⁻¹) = 0` and `D_{k₂}(r₂, r₂⁻¹) = 0`, **`r₂ < r₁` strictly**
   (`q_crit(1) > q_crit(2) > ... > q_crit(15) > q_crit(16) > ... > 1`);
3. **Exact Sign Characterization:** For any `q > 1` and critical root `r > 1` of `D_{n+1}`,
   `0 < D_{n+1}(q, qi) ↔ q < r` and `D_{n+1}(q, qi) < 0 ↔ r < q`. -/
theorem n70_bring_critical_root_strict_antitonicity
    {r1 r1i r2 r2i q qi : R}
    (hr1i : r1 * r1i = 1) (hr2i : r2 * r2i = 1) (hqi : q * qi = 1)
    (hr1 : 1 < r1) (hr2 : 1 < r2) (hq1 : 1 < q)
    {n1 n2 : ℕ} (hn : n1 < n2)
    (hroot1 : bringDenom r1 r1i (n1 + 1) = 0)
    (hroot2 : bringDenom r2 r2i (n2 + 1) = 0) :
    r2 < r1 ∧
    (0 < bringDenom q qi (n1 + 1) ↔ q < r1) ∧
    (bringDenom q qi (n1 + 1) < 0 ↔ r1 < q) := by
  have hr2_lt_r1 : r2 < r1 := by
    rcases lt_or_ge r2 r1 with h | hge
    · exact h
    · have hmono_q : bringDenom r2 r2i (n1 + 1) ≤ bringDenom r1 r1i (n1 + 1) := by
        rcases lt_or_eq_of_le hge with hlt | heq
        · exact le_of_lt (bringDenom_strict_anti_in_q hr1i hr2i hr1 hlt n1)
        · have hqi_eq : r1i = r2i := by
            have hdiff : r1 * (r1i - r2i) = 0 := by rw [mul_sub, hr1i, heq, hr2i, sub_self]
            have hr1p : 0 < r1 := lt_trans zero_lt_one hr1
            rcases lt_trichotomy r1i r2i with hlt' | heq' | hgt'
            · have := mul_neg_of_pos_of_neg hr1p (by linarith : r1i - r2i < 0); linarith
            · exact heq'
            · have := mul_pos hr1p (by linarith : 0 < r1i - r2i); linarith
          rw [heq, hqi_eq]
      have hfac1 := (n70_bring_denom_sweedler_factorization_and_low_rung_polynomials hr2i).1 n1
      have hfac2 := (n70_bring_denom_sweedler_factorization_and_low_rung_polynomials hr2i).1 n2
      have hw2p : 0 < sweedlerStep r2 := by
        unfold sweedlerStep
        have hr2p : 0 < r2 := lt_trans zero_lt_one hr2
        have h1 : (1 : R) ^ 2 < r2 ^ 2 := pow_lt_pow_of_lt zero_lt_one hr2 1
        linarith
      have hpow_lt : r2 ^ n1 < r2 ^ n2 := pow_strict_mono_exp hr2 hn
      have hanti_k : bringDenom r2 r2i (n2 + 1) < bringDenom r2 r2i (n1 + 1) := by
        rw [hfac1, hfac2]
        have := mul_lt_mul_of_pos_left hpow_lt hw2p
        linarith
      linarith
  have hpos_iff : 0 < bringDenom q qi (n1 + 1) ↔ q < r1 := by
    constructor
    · intro hpos
      rcases lt_or_ge q r1 with h | hge
      · exact h
      · rcases lt_or_eq_of_le hge with hlt | heq
        · have := bringDenom_strict_anti_in_q hr1i hqi hr1 hlt n1
          linarith
        · have hqi_eq : r1i = qi := by
            have hdiff : r1 * (r1i - qi) = 0 := by rw [mul_sub, hr1i, heq, hqi, sub_self]
            have hr1p : 0 < r1 := lt_trans zero_lt_one hr1
            rcases lt_trichotomy r1i qi with hlt' | heq' | hgt'
            · have := mul_neg_of_pos_of_neg hr1p (by linarith : r1i - qi < 0); linarith
            · exact heq'
            · have := mul_pos hr1p (by linarith : 0 < r1i - qi); linarith
          rw [← heq, ← hqi_eq] at hpos
          linarith
    · intro hlt
      have := bringDenom_strict_anti_in_q hqi hr1i hq1 hlt n1
      linarith
  have hneg_iff : bringDenom q qi (n1 + 1) < 0 ↔ r1 < q := by
    constructor
    · intro hneg
      rcases lt_or_ge r1 q with h | hge
      · exact h
      · rcases lt_or_eq_of_le hge with hlt | heq
        · have := bringDenom_strict_anti_in_q hqi hr1i hq1 hlt n1
          linarith
        · have hqi_eq : qi = r1i := by
            have hdiff : q * (qi - r1i) = 0 := by rw [mul_sub, hqi, heq, hr1i, sub_self]
            have hqp : 0 < q := lt_trans zero_lt_one hq1
            rcases lt_trichotomy qi r1i with hlt' | heq' | hgt'
            · have := mul_neg_of_pos_of_neg hqp (by linarith : qi - r1i < 0); linarith
            · exact heq'
            · have := mul_pos hqp (by linarith : 0 < qi - r1i); linarith
          rw [heq, hqi_eq] at hneg
          linarith
    · intro hlt
      have := bringDenom_strict_anti_in_q hr1i hqi hr1 hlt n1
      linarith
  exact ⟨hr2_lt_r1, hpos_iff, hneg_iff⟩

-- Helper: cleared sign evaluation of `bringDenom q qi (n + 1)` at `M * q = N`.
omit [LinearOrder R] [IsStrictOrderedRing R] in
private lemma bringDenom_scaled_eq {q qi M : R} (hinv : q * qi = 1) (n : ℕ) :
    M ^ (n + 2) * bringDenom q qi (n + 1) =
      M ^ (n + 2) - (M * q) ^ n * ((M * q) ^ 2 - M ^ 2) := by
  have hfac := (n70_bring_denom_sweedler_factorization_and_low_rung_polynomials hinv).1 n
  rw [hfac]
  unfold sweedlerStep
  have h1 : M ^ (n + 2) = M ^ n * M ^ 2 := by rw [← pow_add]
  rw [h1]
  have h2 : M ^ n * M ^ 2 * (1 - (q ^ 2 - 1) * q ^ n) =
      M ^ n * M ^ 2 - (M * q) ^ n * ((M * q) ^ 2 - M ^ 2) := by
    rw [mul_pow, mul_pow]
    ring
  exact h2

/-- **Theorem 3 (`n70_nuclear_magic_chamber_and_calibration_stability_separation`):**
Exact ring-first stability classification of `D₁₃`, `D₁₄`, `D₁₅`, `D₁₆` against the `7/7`
nuclear magic chamber `q ∈ (110417/10⁵, 111793/10⁵)` (`#19278`):
1. `k = 13`: `D₁₃(111793/10⁵) > 0` (`q_crit(13) > 1.11793`, pole-safe across the ENTIRE chamber);
2. `k = 14`: `D₁₄(111493/10⁵) > 0` AND `D₁₄(111494/10⁵) < 0` (`q_crit(14) ∈ (1.11493, 1.11494)`,
   crossing zero inside the upper `21.7%` sliver of the chamber, `+4,466 ppm` above `q₀`);
3. `k = 15`: `D₁₅(1109979/10⁶) > 0` AND `D₁₅(1109980/10⁶) < 0` (`q_crit(15) ∈ (1.109979, 1.109980)`,
   sitting only `+0.884 ppm` above `q₀`);
4. `k = 16`: `D₁₆(110550/10⁵) > 0` AND `D₁₆(110551/10⁵) < 0` (`q_crit(16) ∈ (1.10550, 1.10551)`,
   crossing zero inside the lower chamber below `q₀`, `-4,034 ppm`). -/
theorem n70_nuclear_magic_chamber_and_calibration_stability_separation :
    (∀ q qi : R, q * qi = 1 → (10 : R) ^ 5 * q = 111793 → 0 < bringDenom q qi 13) ∧
    (∀ q qi : R, q * qi = 1 → (10 : R) ^ 5 * q = 111493 → 0 < bringDenom q qi 14) ∧
    (∀ q qi : R, q * qi = 1 → (10 : R) ^ 5 * q = 111494 → bringDenom q qi 14 < 0) ∧
    (∀ q qi : R, q * qi = 1 → (10 : R) ^ 6 * q = 1109979 → 0 < bringDenom q qi 15) ∧
    (∀ q qi : R, q * qi = 1 → (10 : R) ^ 6 * q = 1109980 → bringDenom q qi 15 < 0) ∧
    (∀ q qi : R, q * qi = 1 → (10 : R) ^ 5 * q = 110550 → 0 < bringDenom q qi 16) ∧
    (∀ q qi : R, q * qi = 1 → (10 : R) ^ 5 * q = 110551 → bringDenom q qi 16 < 0) := by
  have h15 := qou_qk25_n70_ceiling_is_15_and_knife_edge_sign_flip (R := R)
  have hpos_of_scaled : ∀ (q qi : R) (n : ℕ) (M N : R),
      q * qi = 1 → 0 < M → M * q = N →
      N ^ n * (N ^ 2 - M ^ 2) < M ^ (n + 2) → 0 < bringDenom q qi (n + 1) := by
    intro q qi n M N hinv hMp hMq hlt
    have hsc := bringDenom_scaled_eq (M := M) hinv n
    rw [hMq] at hsc
    have hpos : 0 < M ^ (n + 2) * bringDenom q qi (n + 1) := by rw [hsc]; linarith
    have hMpow : 0 < M ^ (n + 2) := pow_pos_of_pos hMp (n + 2)
    rcases le_or_gt (bringDenom q qi (n + 1)) 0 with hle | hp
    · have := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hMpow) hle; linarith
    · exact hp
  have hneg_of_scaled : ∀ (q qi : R) (n : ℕ) (M N : R),
      q * qi = 1 → 0 < M → M * q = N →
      M ^ (n + 2) < N ^ n * (N ^ 2 - M ^ 2) → bringDenom q qi (n + 1) < 0 := by
    intro q qi n M N hinv hMp hMq hlt
    have hsc := bringDenom_scaled_eq (M := M) hinv n
    rw [hMq] at hsc
    have hneg : M ^ (n + 2) * bringDenom q qi (n + 1) < 0 := by rw [hsc]; linarith
    have hMpow : 0 < M ^ (n + 2) := pow_pos_of_pos hMp (n + 2)
    rcases lt_or_ge (bringDenom q qi (n + 1)) 0 with hn | hge
    · exact hn
    · have := mul_nonneg (le_of_lt hMpow) hge; linarith
  refine ⟨?_, ?_, ?_, h15.2.1, h15.2.2.1, ?_, ?_⟩
  · intro q qi hinv hq
    exact hpos_of_scaled q qi 12 ((10 : R) ^ 5) 111793 hinv (by norm_num) hq (by norm_num)
  · intro q qi hinv hq
    exact hpos_of_scaled q qi 13 ((10 : R) ^ 5) 111493 hinv (by norm_num) hq (by norm_num)
  · intro q qi hinv hq
    exact hneg_of_scaled q qi 13 ((10 : R) ^ 5) 111494 hinv (by norm_num) hq (by norm_num)
  · intro q qi hinv hq
    exact hpos_of_scaled q qi 15 ((10 : R) ^ 5) 110550 hinv (by norm_num) hq (by norm_num)
  · intro q qi hinv hq
    exact hneg_of_scaled q qi 15 ((10 : R) ^ 5) 110551 hinv (by norm_num) hq (by norm_num)

/-- **Theorem 5 (`n70_optionA_consistent_hierarchy_all_rungs_12_to_16`):**
Under gauge-consistent Option A (`M_4C = M_U`), given the 1-loop `(1,1,1,0)` relation
`44 L_UV(k) = C - 109 k ΔL_S` (`C = 9 u_EM - 24 u₂`, `ΔL_S > 0`) and `L_tot(k) = k ΔL_S + L_UV(k)`:
1. Both `L_UV` and `L_tot` are strictly decreasing across consecutive rungs
   (`44 (L_UV(k+1) - L_UV(k)) = -109 ΔL_S < 0`, `44 (L_tot(k+1) - L_tot(k)) = -65 ΔL_S < 0`);
2. Whenever `0 < L_UV(16)`, ALL FIVE rungs `k ∈ {12, 13, 14, 15, 16}` satisfy `0 < L_UV(k)`
   (equivalently `L_IR(k) < L_tot(k)`, i.e., strict gauge-consistent Option A ordering
   `M_Z < M_R(k) < M_4C = M_U(k)` with zero gauge contradiction on any rung `12..16`). -/
theorem n70_optionA_consistent_hierarchy_all_rungs_12_to_16
    {C dLS : R} (hdLS : 0 < dLS)
    {LUV : ℕ → R} (hLUV : ∀ k : ℕ, 44 * LUV k = C - 109 * (k : R) * dLS)
    (h16 : 0 < LUV 16) :
    (∀ k : ℕ, LUV (k + 1) < LUV k) ∧
    (∀ k : ℕ, ((k + 1 : ℕ) : R) * dLS + LUV (k + 1) < (k : R) * dLS + LUV k) ∧
    (∀ k : ℕ, k ≤ 16 → 0 < LUV k) := by
  have hdec_uv : ∀ k : ℕ, LUV (k + 1) < LUV k := by
    intro k
    have h0 := hLUV k
    have h1 := hLUV (k + 1)
    push_cast at h1
    linarith
  have hdec_tot : ∀ k : ℕ, ((k + 1 : ℕ) : R) * dLS + LUV (k + 1) < (k : R) * dLS + LUV k := by
    intro k
    have h0 := hLUV k
    have h1 := hLUV (k + 1)
    push_cast at h1 ⊢
    linarith
  have hall_pos : ∀ k : ℕ, k ≤ 16 → 0 < LUV k := by
    intro k hk
    have hkR : (k : R) ≤ 16 := by exact_mod_cast hk
    have h0 := hLUV k
    have h16eq := hLUV 16
    push_cast at h16eq
    have hmul : 109 * (k : R) * dLS ≤ 109 * (16 : R) * dLS := by
      have : 109 * (k : R) ≤ 109 * (16 : R) := by linarith
      exact mul_le_mul_of_nonneg_right this (le_of_lt hdLS)
    linarith
  exact ⟨hdec_uv, hdec_tot, hall_pos⟩

/-- **Theorem 6 (`n70_typeI_and_d5_seesaw_per_rung_scaling`):**
Exact per-rung seesaw scaling over any ordered commutative ring with `0 < w < 1`, `0 < M_Z`,
`0 < m_D`:
1. On Type-I seesaw `m_ν(k) * M(k) = m_D²` with `M(k) * w^k = M_Z`, every single rung step
   scales `m_ν` by `w`: `m_ν(k+1) = w * m_ν(k) < m_ν(k)` strictly (`4.31×` per rung at `q₀`);
2. On `d = 5` doublet seesaw with mediator rung `k_med = k + 1` (`M_NR(k) * w^(k-1) = M_Z`,
   `m_ν^{(d5)}(k) * M_NR(k) = m_D²`), `w * m_ν^{(d5)}(k) = m_ν^{(I)}(k)` (`m_ν^{(I)}(k) < m_ν^{(d5)}(k)`). -/
theorem n70_typeI_and_d5_seesaw_per_rung_scaling
    {MZ w mD Mk Mk1 MNR mnu_k mnu_k1 mnu_d5 : R}
    (hMZ : 0 < MZ) (hw0 : 0 < w) (hw1 : w < 1) (hmD : 0 < mD)
    {k : ℕ} (hMk : Mk * w ^ k = MZ) (hMk1 : Mk1 * w ^ (k + 1) = MZ)
    (hMNR : MNR * w ^ k = MZ * w)
    (hnu_k : mnu_k * Mk = mD ^ 2) (hnu_k1 : mnu_k1 * Mk1 = mD ^ 2)
    (hnu_d5 : mnu_d5 * MNR = mD ^ 2) :
    mnu_k1 = w * mnu_k ∧
    mnu_k1 < mnu_k ∧
    w * mnu_d5 = mnu_k ∧
    mnu_k < mnu_d5 := by
  have hwk : 0 < w ^ k := pow_pos_of_pos hw0 k
  have hwk1 : 0 < w ^ (k + 1) := pow_pos_of_pos hw0 (k + 1)
  have hMkp : 0 < Mk := by
    rcases le_or_gt Mk 0 with hle | hp
    · have := mul_nonpos_of_nonpos_of_nonneg hle (le_of_lt hwk); linarith
    · exact hp
  have hMk1p : 0 < Mk1 := by
    rcases le_or_gt Mk1 0 with hle | hp
    · have := mul_nonpos_of_nonpos_of_nonneg hle (le_of_lt hwk1); linarith
    · exact hp
  have hMNRp : 0 < MNR := by
    have hMZw : 0 < MZ * w := mul_pos hMZ hw0
    rcases le_or_gt MNR 0 with hle | hp
    · have := mul_nonpos_of_nonpos_of_nonneg hle (le_of_lt hwk); linarith
    · exact hp
  have hmD2 : 0 < mD ^ 2 := by rw [sq]; exact mul_pos hmD hmD
  have hmnu_kp : 0 < mnu_k := by
    rcases le_or_gt mnu_k 0 with hle | hp
    · have := mul_nonpos_of_nonpos_of_nonneg hle (le_of_lt hMkp); linarith
    · exact hp
  have hmnu_d5p : 0 < mnu_d5 := by
    rcases le_or_gt mnu_d5 0 with hle | hp
    · have := mul_nonpos_of_nonpos_of_nonneg hle (le_of_lt hMNRp); linarith
    · exact hp
  have hMk1_w : Mk1 * w = Mk := by
    have hdiff : (Mk1 * w - Mk) * w ^ k = 0 := by
      have : Mk1 * w * w ^ k = Mk1 * w ^ (k + 1) := by rw [pow_succ]; ring
      linear_combination this + hMk1 - hMk
    rcases lt_trichotomy (Mk1 * w) Mk with hlt | heq | hgt
    · have := mul_neg_of_neg_of_pos (by linarith : Mk1 * w - Mk < 0) hwk; linarith
    · exact heq
    · have := mul_pos (by linarith : 0 < Mk1 * w - Mk) hwk; linarith
  have hstep : mnu_k1 = w * mnu_k := by
    have hdiff : (mnu_k1 - w * mnu_k) * Mk1 = 0 := by
      calc
        (mnu_k1 - w * mnu_k) * Mk1 = mnu_k1 * Mk1 - mnu_k * (Mk1 * w) := by ring
        _ = mD ^ 2 - mnu_k * Mk := by rw [hnu_k1, hMk1_w]
        _ = mD ^ 2 - mD ^ 2 := by rw [hnu_k]
        _ = 0 := by ring
    rcases lt_trichotomy mnu_k1 (w * mnu_k) with hlt | heq | hgt
    · have := mul_neg_of_neg_of_pos (by linarith : mnu_k1 - w * mnu_k < 0) hMk1p; linarith
    · exact heq
    · have := mul_pos (by linarith : 0 < mnu_k1 - w * mnu_k) hMk1p; linarith
  have hlt1 : mnu_k1 < mnu_k := by
    rw [hstep]
    have := mul_lt_mul_of_pos_right hw1 hmnu_kp
    linarith
  have hMNR_eq : MNR = Mk * w := by
    have hdiff : (MNR - Mk * w) * w ^ k = 0 := by
      calc
        (MNR - Mk * w) * w ^ k = MNR * w ^ k - (Mk * w ^ k) * w := by ring
        _ = MZ * w - MZ * w := by rw [hMNR, hMk]
        _ = 0 := by ring
    rcases lt_trichotomy MNR (Mk * w) with hlt | heq | hgt
    · have := mul_neg_of_neg_of_pos (by linarith : MNR - Mk * w < 0) hwk; linarith
    · exact heq
    · have := mul_pos (by linarith : 0 < MNR - Mk * w) hwk; linarith
  have hd5_eq : w * mnu_d5 = mnu_k := by
    have hdiff : (w * mnu_d5 - mnu_k) * Mk = 0 := by
      calc
        (w * mnu_d5 - mnu_k) * Mk = mnu_d5 * (Mk * w) - mnu_k * Mk := by ring
        _ = mnu_d5 * MNR - mD ^ 2 := by rw [← hMNR_eq, hnu_k]
        _ = mD ^ 2 - mD ^ 2 := by rw [hnu_d5]
        _ = 0 := by ring
    rcases lt_trichotomy (w * mnu_d5) mnu_k with hlt | heq | hgt
    · have := mul_neg_of_neg_of_pos (by linarith : w * mnu_d5 - mnu_k < 0) hMkp; linarith
    · exact heq
    · have := mul_pos (by linarith : 0 < w * mnu_d5 - mnu_k) hMkp; linarith
  have hd5_lt : mnu_k < mnu_d5 := by
    rw [← hd5_eq]
    have := mul_lt_mul_of_pos_right hw1 hmnu_d5p
    linarith
  exact ⟨hstep, hlt1, hd5_eq, hd5_lt⟩

end OrderedBringTower

/-! ## §2. Honest `§3b-cond` Majorana-Doubling + Option A Premise (`selected = "none"`, Zero Global Instances) -/

section MajoranaOptionACapstone

/-- **`§3b-cond` Majorana Bilinear Doubling + `N70` + Option A Premise (`N70MajoranaOptionAPremise`,
zero global instances, `fake_retirements = 0`, `fitted_parameters = 0`, `selected = "none"`):**
Cleanly replaces the withdrawn gauge-inconsistent `F19` geometric mean (`M_4C² = M_Z M_R`) with
the gauge-consistent **Majorana bilinear half-rung doubling premise** (`M_R · M_Z = A_R²`,
`A_R · w^m = M_Z`, forcing even `k_R = 2 m`), while keeping ALL THREE unproved structural targets
explicitly conditional! The window fields `hw14`, `hw16` are the exact window `W14|16`
(`r₁₆ < q < r₁₄`, `r_n` the root `> 1` of `q^(n-1)(q^2 - 1) = 1`); no numerical value of `q`. -/
structure N70MajoranaOptionAPremise
    (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi MZ AR MR : R) (kR m : ℕ) : Prop where
  hinv : q * qi = 1
  hq1 : 1 < q
  hw14 : q ^ 13 * (q ^ 2 - 1) < 1
  hw16 : 1 < q ^ 15 * (q ^ 2 - 1)
  hMZ : 0 < MZ
  half_rung_amplitude : AR * sweedlerStep q ^ m = MZ
  majorana_bilinear_square : MR * MZ = AR ^ 2
  rung_lock : MR * sweedlerStep q ^ kR = MZ
  n70_pole_safe : 0 < bringDenom q qi kR
  maximal_even_termination : ∀ j : ℕ, 0 < bringDenom q qi (2 * j) → 2 * j ≤ kR

/-- **Theorem 7 (`n70_majorana_even_vs_odd_ceiling_separation`) & Theorem 8 (`n70_bring_tower_and_majorana_parity_capstone`):**
Proves the complete conditional boundary for `N70` + `k_R`:
1. Under `N70MajoranaOptionAPremise` (bilinear doubling + `N70` index map + maximal termination),
   `k_R = 2 m` is forced even (with ZERO appeal to withdrawn `F19`) AND `k_R = 14`, `m = 7`;
2. Without bilinear doubling (relying only on CPT / `M_R²` bar-invariance), `k = 15` remains
   algebraically allowed: if moreover `q < r₁₅` (`q^14 (q^2 - 1) < 1`, so `q ∈ W15`), it is the
   `N70` maximal pole-safe rung (`0 < D_k ↔ k ≤ 15`). Whether a numerical `q` lies below the
   knife edge `r₁₅ ∈ (1.109979, 1.109980)` is a probe fact, not a hypothesis here. -/
theorem n70_bring_tower_and_majorana_parity_capstone
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi MZ AR MR : R} {kR m : ℕ}
    (P : N70MajoranaOptionAPremise R q qi MZ AR MR kR m) :
    kR = 2 * m ∧
    kR = 14 ∧
    m = 7 ∧
    sweedlerStep qi ^ kR = qi ^ (2 * kR) * sweedlerStep q ^ kR ∧
    (q ^ 14 * (q ^ 2 - 1) < 1 → ∀ k : ℕ, 0 < bringDenom q qi k ↔ k ≤ 15) := by
  have h15_iff : q ^ 14 * (q ^ 2 - 1) < 1 → ∀ k : ℕ, 0 < bringDenom q qi k ↔ k ≤ 15 :=
    fun hw15 => (qou_qk25_n70_ceiling_is_15_and_knife_edge_sign_flip (R := R)).1
      q qi P.hinv P.hq1 hw15 P.hw16
  have hq1 : (1 : R) < q := P.hq1
  have hf2 := f2_n70_even_rung_ceiling_k4c_le_7 q qi P.hinv P.hq1 P.hw14 P.hw16
  have hw0 : 0 < sweedlerStep q := by
    unfold sweedlerStep
    have hsq : (1 : R) ^ 2 < q ^ 2 := by
      rw [sq, sq]
      exact lt_trans (mul_lt_mul_of_pos_right hq1 zero_lt_one)
        (mul_lt_mul_of_pos_left hq1 (lt_trans zero_lt_one hq1))
    linarith
  have hw1 : sweedlerStep q < 1 := by
    have h13 : (1 : R) ≤ q ^ 13 := one_le_pow₀ (le_of_lt hq1)
    have hle : q ^ 2 - 1 ≤ q ^ 13 * (q ^ 2 - 1) := by
      have h := mul_le_mul_of_nonneg_right h13 (le_of_lt hw0)
      unfold sweedlerStep at h
      linarith
    unfold sweedlerStep
    linarith [P.hw14]
  have hdich := n70_majorana_bilinear_bar_parity_dichotomy P.hinv m kR
    P.half_rung_amplitude P.majorana_bilinear_square
  have h2m_lock : MR * sweedlerStep q ^ (2 * m) = MZ := by
    have h0 := hdich.1.1
    rcases lt_trichotomy (MR * sweedlerStep q ^ (2 * m)) MZ with hlt | heq | hgt
    · have := mul_neg_of_pos_of_neg P.hMZ (by linarith : MR * sweedlerStep q ^ (2 * m) - MZ < 0)
      linarith
    · exact heq
    · have := mul_pos P.hMZ (by linarith : 0 < MR * sweedlerStep q ^ (2 * m) - MZ)
      linarith
  -- Equal scale M_R at exponents kR and 2*m forces kR = 2*m
  have hkR_eq_2m : kR = 2 * m := by
    have hord := qou_qk25_sweedler_rung_parity_vs_gauge_order_contradiction
      P.hMZ hw0 hw1 P.rung_lock h2m_lock
    have hle1 : kR ≤ 2 * m := hord.2.1.mp (le_refl MR)
    have hord2 := qou_qk25_sweedler_rung_parity_vs_gauge_order_contradiction
      P.hMZ hw0 hw1 h2m_lock P.rung_lock
    have hle2 : 2 * m ≤ kR := hord2.2.1.mp (le_refl MR)
    omega
  have hm_le7 : m ≤ 7 := by
    have hps : 0 < bringDenom q qi (2 * m) := by rw [← hkR_eq_2m]; exact P.n70_pole_safe
    exact (hf2.2.2.1 m).mp hps
  have hle15 : kR ≤ 15 := by omega
  have h14pos : 0 < bringDenom q qi (2 * 7) := hf2.1
  have hge14 : 2 * 7 ≤ kR := P.maximal_even_termination 7 h14pos
  have hkR14 : kR = 14 := by omega
  have hm7 : m = 7 := by omega
  have hbar_even : sweedlerStep qi ^ kR = qi ^ (2 * kR) * sweedlerStep q ^ kR := by
    rw [hkR_eq_2m]
    have h4 : 2 * (2 * m) = 4 * m := by ring
    rw [h4]
    exact hdich.1.2
  exact ⟨hkR_eq_2m, hkR14, hm7, hbar_even, h15_iff⟩

end MajoranaOptionACapstone

end QOU.StandardModel.N70BringTowerCeilingAndMajoranaParityBridge
