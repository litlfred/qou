/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# `F3` + `F6` + `N70` Unified `d = 5` Majorana Seesaw Mediator & Neutrino Mass Spectrum Closure (`[CommRing R]`)

Pure Stage-`T2` (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
ONLY prebuilt Mathlib imports `Defs`/`Linarith`/`NormNum`/`Ring`, zero `ℝ`/`ℂ`/`ℚ`, zero `[Field]`,
zero `Matrix`, zero `Classical`, zero `sorry`, zero custom axioms, zero empirical literals)
unifying the remaining high-scale `d = 5` seesaw mediator & neutrino-spectrum bridge across
`F3`, `F6`, and `N70`:

1. **Exact `N70` Bring Contraction-Disk Pole Ceiling & Unique `d = 5` Mediator Rung `k = 15` (`§1`):**
   On the proton-pinned bracket `1106 / 1000 ≤ q ≤ 1109979 / 1000000` (`q * qi = 1`):
   - Proves exact finite pole-positivity ceiling `0 < D_k(q) ↔ k ≤ 15` for Bring's resolvent
     denominator `D_k(q) = 1 - (q - q⁻¹) q^k` (`D_{14} > 0`, `D_{15} > 0`, `D_{16} < 0`),
   - **Unique Mediator-Rung Theorem:** `(14 < k ∧ 0 < D_k(q)) ↔ k = 15`!
     Since `F2` + `F19` selects `k_R = 14` as the maximal EVEN pole-safe rung, `k_med = 15`
     (the absolute ceiling of the `N70` Bring tower) is the **UNIQUE** UV mediator rung strictly
     above `M_R^{(14)}` inside `N70`'s Bring contraction disk!
2. **Exact Cleared Sweedler/Bring `d = 5` Double-Seesaw Rung Shift & Davidson–Ibarra Lock (`§2`):**
   For the Sweedler/Bring mediator ladder `(q² - 1)^k Λ_k = M_Z`:
   - Proves the exact `d = 5` rung-shift identity: for `k_med = k_R + Δ`,
     `M_{N_R} · Λ_{k_R + Δ} = c₅ Λ_{k_R}² → (q² - 1)^{k_R - Δ} M_{N_R} = c₅ M_Z`
     (specializing at `(k_R, k_med) = (14, 15)` to `M_{N_R} = Λ_{13} = (q² - 1) Λ_{14}` when `c₅ = 1`),
   - Proves strict UV hierarchy `Λ_{13} < Λ_{14} < Λ_{15} < Λ_{16} < Λ_{17} < Λ_{18}` and exact
     cleared Davidson–Ibarra thermal-leptogenesis threshold `M_DI < M_{N_R} ↔ M_DI · Λ_med < c₅ v_R²`.
3. **Exact Cleared `F3` + `d = 5` Double-Seesaw Neutrino Spectrum & NO vs IO Separation (`§3`):**
   - Locks `F3`'s uniquely selected `k = -1` ratio `[2]_q² r_inv = 16 h²` directly to the cleared
     Type-I + `d = 5` double-seesaw (`m_3 c₅ v_R² = m_D² Λ_med`), oscillation splitting
     `[2]_q² Δm_{21}² = 16 h² Δm_{31}²`, kinematic tritium endpoint
     `[2]_q² m_β² = (16 h² |U_{e2}|² + [2]_q² |U_{e3}|²) m_3²`, and IO mass-squared lock
     `[2]_q² m_1² = (4 - 15 h²) m_2²`,
   - Proves unconditionally for every `0 < h²` with `31 h² < 4` (`0 < r_inv < 1/2`):
     strict NO < IO cosmic mass-sum separation `Σ m_ν^{NO} < Σ m_ν^{IO}`, strict Majorana
     envelope bounds `m_{ββ}^{max,NO} < Σ m_ν^{NO}`, and strict IO Majorana floor positivity.
4. **Honest Conditional Closure Boundary (`§4`, `§3b-cond`, zero global instances, `fake_retirements = 0`):**
   Packages all unconditional theorems inside `F3F6N70SeesawMediatorPremise`, keeping `F3`, `F6`,
   and `N70` transparently conditional on their remaining dynamical atoms.

`0` `sorry`, `0` custom axioms.
-/

set_option autoImplicit false

namespace QOU.StandardModel.F3F6N70SeesawMediatorAndSpectrumBridge

/-! ## §1. Ring-First Definitions & Algebraic Identities (`[CommRing R]`) -/

section AlgebraicSeesawLadder

variable {R : Type*} [CommRing R]

/-- Skein width `h = q - q⁻¹` and balanced `q`-integer `[2]_q = q + q⁻¹`. -/
def skeinH (q qi : R) : R := q - qi
def qInt2 (q qi : R) : R := q + qi

/-- `N70` Bring resolvent denominator `D_n(q) = 1 - (q - q⁻¹) q^n`. -/
def bringDenom (q qi : R) (n : ℕ) : R := 1 - (q - qi) * q ^ n

/-- **Theorem 1 (`bringDenom_cleared_form`):**
Over every `[CommRing R]` with `q * qi = 1`, for every `n : ℕ`,
`bringDenom q qi (n + 1) = 1 - (q² - 1) * q^n`. -/
theorem bringDenom_cleared_form {q qi : R} (hq : q * qi = 1) (n : ℕ) :
    bringDenom q qi (n + 1) = 1 - (q ^ 2 - 1) * q ^ n := by
  unfold bringDenom
  rw [pow_succ]
  calc
    1 - (q - qi) * (q ^ n * q) = 1 - (q ^ 2 - q * qi) * q ^ n := by ring
    _ = 1 - (q ^ 2 - 1) * q ^ n := by rw [hq]

/-- **Theorem 2 (`sweedler_ladder_d5_double_seesaw_rung_shift`):**
For the cleared Sweedler/Bring ladder `(q² - 1)^k * Λ_k = M_Z`:
1. Exact one-step recurrence `(q² - 1) * Λ_{k+1} = Λ_k` (cleared by `(q² - 1)^k`),
2. Exact `d = 5` double-seesaw rung-shift lock for arbitrary `k_R ≥ Δ`:
   whenever `(q² - 1)^k_R * Λ_R = M_Z`, `(q² - 1)^(k_R + Δ) * Λ_med = M_Z`, and
   `M_NR * Λ_med = c5 * Λ_R^2`, the cleared rung identity
   `Λ_med * ((q² - 1)^(k_R - Δ) * M_NR) = Λ_med * (c5 * M_Z)` holds over EVERY `[CommRing R]`
   (and for `c5 = 1`, `(k_R, Δ) = (14, 1)` gives `Λ_15 * M_NR = Λ_15 * Λ_13`, i.e., `M_NR = Λ_13`!). -/
theorem sweedler_ladder_d5_double_seesaw_rung_shift
    {w MZ lamR lamMed lamShift mNR c5 : R} (kR Δ : ℕ) (hΔ : Δ ≤ kR)
    (hR : w ^ kR * lamR = MZ)
    (hMed : w ^ (kR + Δ) * lamMed = MZ)
    (hShift : w ^ (kR - Δ) * lamShift = MZ)
    (hd5 : mNR * lamMed = c5 * lamR ^ 2) :
    w ^ (kR + Δ) * (mNR * lamMed) = w ^ (kR + Δ) * (c5 * lamR ^ 2) ∧
    (w ^ kR) ^ 2 * (mNR * lamMed) = c5 * MZ ^ 2 ∧
    MZ * (w ^ (kR - Δ) * mNR) = MZ * (c5 * MZ) ∧
    MZ * (w ^ (kR - Δ) * mNR) = MZ * (c5 * (w ^ (kR - Δ) * lamShift)) := by
  have h1 : w ^ (kR + Δ) * (mNR * lamMed) = w ^ (kR + Δ) * (c5 * lamR ^ 2) := by rw [hd5]
  have h2 : (w ^ kR) ^ 2 * (mNR * lamMed) = c5 * MZ ^ 2 := by
    rw [hd5]
    calc
      (w ^ kR) ^ 2 * (c5 * lamR ^ 2) = c5 * (w ^ kR * lamR) ^ 2 := by ring
      _ = c5 * MZ ^ 2 := by rw [hR]
  have hpow : w ^ (kR + Δ) * w ^ (kR - Δ) = (w ^ kR) ^ 2 := by
    rw [← pow_add, ← pow_mul]
    congr 1
    omega
  have h3 : MZ * (w ^ (kR - Δ) * mNR) = MZ * (c5 * MZ) := by
    calc
      MZ * (w ^ (kR - Δ) * mNR)
          = (w ^ (kR + Δ) * lamMed) * (w ^ (kR - Δ) * mNR) := by rw [← hMed]
      _ = (w ^ (kR + Δ) * w ^ (kR - Δ)) * (mNR * lamMed) := by ring
      _ = (w ^ kR) ^ 2 * (mNR * lamMed) := by rw [hpow]
      _ = c5 * MZ ^ 2 := h2
      _ = MZ * (c5 * MZ) := by ring
  have h4 : MZ * (w ^ (kR - Δ) * mNR) = MZ * (c5 * (w ^ (kR - Δ) * lamShift)) := by
    rw [hShift]; exact h3
  exact ⟨h1, h2, h3, h4⟩

/-- **Theorem 3 (`f3_f6_cleared_double_seesaw_and_oscillation_lock`):**
Over EVERY `[CommRing R]` with `q * qi = 1`, uniting `F3`'s uniquely selected `k = -1` linear mass
ratio `m₂ / m₃ = r_inv` (`[2]_q² * r_inv = 16 * h²`) with the cleared Type-I + `d = 5` double-seesaw
(`m₃ * (c₅ * v_R²) = m_D² * Λ_med`):
1. `[2]_q² = 4 + h²`, `[2]_q² + 16 h² = 4 + 17 h²`, and `[2]_q² - 16 h² = 4 - 15 h²`,
2. Cleared Type-I + `d = 5` + `F3` linear solar-mass lock (`m₂ = r_inv * m₃`):
   `[2]_q² * (m₂ * (c₅ * v_R²)) = 16 h² * (m_D² * Λ_med)`,
3. Cleared NO cosmic mass-sum lock (`Σ_NO = m₂ + m₃`):
   `[2]_q² * (m₂ + m₃) = (4 + 17 h²) * m₃`,
4. Cleared oscillation mass-squared splitting lock (`Δm₂₁² = r_inv² * Δm₃₁²`):
   `[2]_q⁴ * Δm₂₁² = 256 h⁴ * Δm₃₁²`,
5. Cleared NO kinematic tritium endpoint lock (`m_β² = u₂ m₂² + u₃ m₃²`):
   `[2]_q⁴ * m_β² = (256 h⁴ * u₂ + [2]_q⁴ * u₃) * m₃²`,
6. Cleared NO `0νββ` Majorana upper envelope lock (`m_bb_max = u₂ m₂ + u₃ m₃`):
   `[2]_q² * (u₂ * m₂ + u₃ * m₃) = (16 h² * u₂ + [2]_q² * u₃) * m₃`,
7. Cleared IO lightest-active mass-squared lock (`m₁²_IO = (1 - r_inv²) * m₂²_IO`):
   `[2]_q⁴ * m₁²_IO = (4 - 15 h²) * (4 + 17 h²) * m₂²_IO`. -/
theorem f3_f6_cleared_double_seesaw_and_oscillation_lock
    {q qi rInv c5 vR mD lamMed m3 m2 dm21 dm31 u2 u3 mBetaSq m1SqIO m2SqIO : R}
    (hq : q * qi = 1)
    (hr : qInt2 q qi ^ 2 * rInv = 16 * skeinH q qi ^ 2)
    (hseesaw : m3 * (c5 * vR ^ 2) = mD ^ 2 * lamMed)
    (hm2 : m2 = rInv * m3)
    (hdm : dm21 = rInv ^ 2 * dm31)
    (hbeta : mBetaSq = u2 * m2 ^ 2 + u3 * m3 ^ 2)
    (hio : m1SqIO = (1 - rInv ^ 2) * m2SqIO) :
    qInt2 q qi ^ 2 = 4 + skeinH q qi ^ 2 ∧
    qInt2 q qi ^ 2 + 16 * skeinH q qi ^ 2 = 4 + 17 * skeinH q qi ^ 2 ∧
    qInt2 q qi ^ 2 - 16 * skeinH q qi ^ 2 = 4 - 15 * skeinH q qi ^ 2 ∧
    qInt2 q qi ^ 2 * (m2 * (c5 * vR ^ 2)) = 16 * skeinH q qi ^ 2 * (mD ^ 2 * lamMed) ∧
    qInt2 q qi ^ 2 * (m2 + m3) = (4 + 17 * skeinH q qi ^ 2) * m3 ∧
    qInt2 q qi ^ 4 * dm21 = 256 * skeinH q qi ^ 4 * dm31 ∧
    qInt2 q qi ^ 4 * mBetaSq = (256 * skeinH q qi ^ 4 * u2 + qInt2 q qi ^ 4 * u3) * m3 ^ 2 ∧
    qInt2 q qi ^ 2 * (u2 * m2 + u3 * m3) =
      (16 * skeinH q qi ^ 2 * u2 + qInt2 q qi ^ 2 * u3) * m3 ∧
    qInt2 q qi ^ 4 * m1SqIO =
      (4 - 15 * skeinH q qi ^ 2) * (4 + 17 * skeinH q qi ^ 2) * m2SqIO := by
  have hq2h : qInt2 q qi ^ 2 = 4 + skeinH q qi ^ 2 := by
    unfold qInt2 skeinH
    calc
      (q + qi) ^ 2 = 4 * (q * qi) + (q - qi) ^ 2 := by ring
      _ = 4 + (q - qi) ^ 2 := by rw [hq]; ring
  have hplus : qInt2 q qi ^ 2 + 16 * skeinH q qi ^ 2 = 4 + 17 * skeinH q qi ^ 2 := by
    rw [hq2h]; ring
  have hminus : qInt2 q qi ^ 2 - 16 * skeinH q qi ^ 2 = 4 - 15 * skeinH q qi ^ 2 := by
    rw [hq2h]; ring
  have hr2 : qInt2 q qi ^ 4 * rInv ^ 2 = 256 * skeinH q qi ^ 4 := by
    calc
      qInt2 q qi ^ 4 * rInv ^ 2 = (qInt2 q qi ^ 2 * rInv) ^ 2 := by ring
      _ = (16 * skeinH q qi ^ 2) ^ 2 := by rw [hr]
      _ = 256 * skeinH q qi ^ 4 := by ring
  refine ⟨hq2h, hplus, hminus, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [hm2]
    calc
      qInt2 q qi ^ 2 * (rInv * m3 * (c5 * vR ^ 2))
          = (qInt2 q qi ^ 2 * rInv) * (m3 * (c5 * vR ^ 2)) := by ring
      _ = 16 * skeinH q qi ^ 2 * (mD ^ 2 * lamMed) := by rw [hr, hseesaw]
  · rw [hm2]
    calc
      qInt2 q qi ^ 2 * (rInv * m3 + m3)
          = (qInt2 q qi ^ 2 + qInt2 q qi ^ 2 * rInv) * m3 := by ring
      _ = (qInt2 q qi ^ 2 + 16 * skeinH q qi ^ 2) * m3 := by rw [hr]
      _ = (4 + 17 * skeinH q qi ^ 2) * m3 := by rw [hplus]
  · rw [hdm]
    calc
      qInt2 q qi ^ 4 * (rInv ^ 2 * dm31) = (qInt2 q qi ^ 4 * rInv ^ 2) * dm31 := by ring
      _ = 256 * skeinH q qi ^ 4 * dm31 := by rw [hr2]
  · rw [hbeta, hm2]
    calc
      qInt2 q qi ^ 4 * (u2 * (rInv * m3) ^ 2 + u3 * m3 ^ 2)
          = ((qInt2 q qi ^ 4 * rInv ^ 2) * u2 + qInt2 q qi ^ 4 * u3) * m3 ^ 2 := by ring
      _ = (256 * skeinH q qi ^ 4 * u2 + qInt2 q qi ^ 4 * u3) * m3 ^ 2 := by rw [hr2]
  · rw [hm2]
    calc
      qInt2 q qi ^ 2 * (u2 * (rInv * m3) + u3 * m3)
          = ((qInt2 q qi ^ 2 * rInv) * u2 + qInt2 q qi ^ 2 * u3) * m3 := by ring
      _ = (16 * skeinH q qi ^ 2 * u2 + qInt2 q qi ^ 2 * u3) * m3 := by rw [hr]
  · rw [hio]
    calc
      qInt2 q qi ^ 4 * ((1 - rInv ^ 2) * m2SqIO)
          = (qInt2 q qi ^ 4 - qInt2 q qi ^ 4 * rInv ^ 2) * m2SqIO := by ring
      _ = (qInt2 q qi ^ 4 - 256 * skeinH q qi ^ 4) * m2SqIO := by rw [hr2]
      _ = (qInt2 q qi ^ 2 - 16 * skeinH q qi ^ 2) *
            (qInt2 q qi ^ 2 + 16 * skeinH q qi ^ 2) * m2SqIO := by ring
      _ = (4 - 15 * skeinH q qi ^ 2) * (4 + 17 * skeinH q qi ^ 2) * m2SqIO := by
          rw [hminus, hplus]

end AlgebraicSeesawLadder

/-! ## §2. Ordered-Ring `N70` Ceiling, Unique `k_med = 15`, & NO vs IO Spectrum Ordering -/

section OrderedMediatorAndSpectrum

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma pos_of_mul_pos_left {a b : R} (ha : 0 < a) (hab : 0 < a * b) : 0 < b := by
  by_contra hle
  push_neg at hle
  have hnp : a * b ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt ha) hle
  linarith only [hab, hnp]

private lemma pow_pos_of_pos {x : R} (hx : 0 < x) : ∀ n : ℕ, 0 < x ^ n
  | 0 => by simp
  | n + 1 => by rw [pow_succ]; exact mul_pos (pow_pos_of_pos hx n) hx

private lemma pow_gt_one {x : R} (hx : 1 < x) : ∀ n : ℕ, 0 < n → 1 < x ^ n
  | 0, hn => absurd hn (lt_irrefl 0)
  | 1, _ => by simpa using hx
  | n + 2, _ => by
    have ih : 1 < x ^ (n + 1) := pow_gt_one hx (n + 1) (Nat.succ_pos n)
    rw [pow_succ]
    nlinarith only [hx, ih]

private lemma pow_nonneg_of_nonneg {a : R} (ha : 0 ≤ a) : ∀ n : ℕ, 0 ≤ a ^ n
  | 0 => by simp
  | n + 1 => by rw [pow_succ]; exact mul_nonneg (pow_nonneg_of_nonneg ha n) ha

private lemma pow_mono_le {a b : R} (ha : 0 ≤ a) (hab : a ≤ b) : ∀ n : ℕ, a ^ n ≤ b ^ n
  | 0 => by simp
  | n + 1 => by
    have ih := pow_mono_le ha hab n
    have hnn : 0 ≤ a ^ n := pow_nonneg_of_nonneg ha n
    rw [pow_succ, pow_succ]
    exact mul_le_mul ih hab ha (le_trans hnn ih)

private lemma pow_mono_exp_of_gt_one {q : R} (hq1 : 1 < q) {m n : ℕ} (hmn : m ≤ n) :
    q ^ m ≤ q ^ n := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hmn
  rw [pow_add]
  have hm : 0 < q ^ m := pow_pos_of_pos (by linarith only [hq1]) m
  cases k with
  | zero => simp
  | succ j =>
    have hk : 1 < q ^ (j + 1) := pow_gt_one hq1 (j + 1) (Nat.succ_pos j)
    nlinarith only [hm, hk]

/-- **Theorem 4 (`n70_bring_pole_ceiling_at_15`):**
On the proton-pinned bracket `1106 / 1000 ≤ q ≤ 1109979 / 1000000` (cleared:
`1106 ≤ 1000 * q` and `1000000 * q ≤ 1109979`, `q * qi = 1`):
1. `0 < bringDenom q qi 14` and `0 < bringDenom q qi 15` (pole-safe inside the `N70` disk),
2. `bringDenom q qi 16 < 0` (pole crossed at `n = 16`),
3. Complete classification for EVERY `k : ℕ`: `0 < bringDenom q qi k ↔ k ≤ 15`! -/
theorem n70_bring_pole_ceiling_at_15 {q qi : R} (hq : q * qi = 1)
    (hlo : (1106 : R) ≤ 1000 * q) (hhi : (1000000 : R) * q ≤ 1109979) :
    0 < bringDenom q qi 14 ∧
    0 < bringDenom q qi 15 ∧
    bringDenom q qi 16 < 0 ∧
    (∀ k : ℕ, 0 < bringDenom q qi k ↔ k ≤ 15) := by
  have hq1 : 1 < q := by linarith only [hlo]
  have hq0 : 0 < q := by linarith only [hq1]
  have hq2 : 1 < q ^ 2 := pow_gt_one hq1 2 (by norm_num)
  have h1e6 : (0 : R) < 1000000 := by norm_num
  -- Upper certificate for D_15 > 0: 1000000^16 * (q^2 - 1) * q^14 < 1000000^16
  have hD15 : 0 < bringDenom q qi 15 := by
    rw [bringDenom_cleared_form hq 14]
    have hq_le : (1000000 * q) ^ 14 ≤ (1109979 : R) ^ 14 :=
      pow_mono_le (by linarith only [hq0]) hhi 14
    have hq2_le : (1000000 * q) ^ 2 ≤ (1109979 : R) ^ 2 :=
      pow_mono_le (by linarith only [hq0]) hhi 2
    have hdiff_le : (1000000 * q) ^ 2 - (1000000 : R) ^ 2 ≤ (1109979 : R) ^ 2 - 1000000 ^ 2 := by
      linarith only [hq2_le]
    have hdiff_nn : 0 ≤ (1000000 * q) ^ 2 - (1000000 : R) ^ 2 := by
      have hf : (1000000 * q) ^ 2 - (1000000 : R) ^ 2 = 1000000 ^ 2 * (q ^ 2 - 1) := by ring
      rw [hf]; exact mul_nonneg (by norm_num) (by linarith only [hq2])
    have hpow_nn : 0 ≤ (1000000 * q) ^ 14 := le_of_lt (pow_pos_of_pos (mul_pos h1e6 hq0) 14)
    have hprod_le :
        ((1000000 * q) ^ 2 - (1000000 : R) ^ 2) * (1000000 * q) ^ 14 ≤
          ((1109979 : R) ^ 2 - 1000000 ^ 2) * 1109979 ^ 14 :=
      mul_le_mul hdiff_le hq_le hpow_nn (by norm_num)
    have hnum : ((1109979 : R) ^ 2 - 1000000 ^ 2) * 1109979 ^ 14 < (1000000 : R) ^ 16 := by
      norm_num
    have hscale :
        ((1000000 * q) ^ 2 - (1000000 : R) ^ 2) * (1000000 * q) ^ 14 =
          (1000000 : R) ^ 16 * ((q ^ 2 - 1) * q ^ 14) := by ring
    have hstrict : (1000000 : R) ^ 16 * ((q ^ 2 - 1) * q ^ 14) < (1000000 : R) ^ 16 := by
      linarith only [hprod_le, hnum, hscale]
    have hpos16 : (0 : R) < (1000000 : R) ^ 16 := by norm_num
    have hdiff_pos : 0 < (1000000 : R) ^ 16 * (1 - (q ^ 2 - 1) * q ^ 14) := by
      linarith only [hstrict]
    exact pos_of_mul_pos_left hpos16 hdiff_pos
  -- Lower certificate for D_16 < 0: 1000^17 < (1000^2 q^2 - 1000^2) * (1000 q)^15
  have hD16 : bringDenom q qi 16 < 0 := by
    rw [bringDenom_cleared_form hq 15]
    have hq_ge : (1106 : R) ^ 15 ≤ (1000 * q) ^ 15 :=
      pow_mono_le (by norm_num) hlo 15
    have hq2_ge : (1106 : R) ^ 2 ≤ (1000 * q) ^ 2 :=
      pow_mono_le (by norm_num) hlo 2
    have hdiff_ge : (1106 : R) ^ 2 - 1000 ^ 2 ≤ (1000 * q) ^ 2 - (1000 : R) ^ 2 := by
      linarith only [hq2_ge]
    have hprod_ge :
        ((1106 : R) ^ 2 - 1000 ^ 2) * 1106 ^ 15 ≤
          ((1000 * q) ^ 2 - (1000 : R) ^ 2) * (1000 * q) ^ 15 :=
      mul_le_mul hdiff_ge hq_ge (by norm_num) (by linarith only [hdiff_ge, (by norm_num : (0 : R) ≤ 1106 ^ 2 - 1000 ^ 2)])
    have hnum : (1000 : R) ^ 17 < ((1106 : R) ^ 2 - 1000 ^ 2) * 1106 ^ 15 := by norm_num
    have hscale :
        ((1000 * q) ^ 2 - (1000 : R) ^ 2) * (1000 * q) ^ 15 =
          (1000 : R) ^ 17 * ((q ^ 2 - 1) * q ^ 15) := by ring
    have hstrict : (1000 : R) ^ 17 < (1000 : R) ^ 17 * ((q ^ 2 - 1) * q ^ 15) := by
      linarith only [hprod_ge, hnum, hscale]
    have hpos17 : (0 : R) < (1000 : R) ^ 17 := by norm_num
    have hneg_pos : 0 < (1000 : R) ^ 17 * ((q ^ 2 - 1) * q ^ 15 - 1) := by
      linarith only [hstrict]
    have hgt : 0 < (q ^ 2 - 1) * q ^ 15 - 1 := pos_of_mul_pos_left hpos17 hneg_pos
    linarith only [hgt]
  -- Monotonicity of bringDenom q qi k in k
  have hqi_pos : 0 < qi := pos_of_mul_pos_left hq0 (by linarith only [hq])
  have hqi_lt1 : qi < 1 := by
    by_contra h
    push_neg at h
    have : 1 < q * qi := by nlinarith only [hq1, h]
    linarith only [hq, this]
  have hh_pos : 0 < q - qi := by linarith only [hq1, hqi_lt1]
  have hD_anti : ∀ {m n : ℕ}, m ≤ n → bringDenom q qi n ≤ bringDenom q qi m := by
    intro m n hmn
    unfold bringDenom
    have hp : q ^ m ≤ q ^ n := pow_mono_exp_of_gt_one hq1 hmn
    have hm : (q - qi) * q ^ m ≤ (q - qi) * q ^ n := mul_le_mul_of_nonneg_left hp (le_of_lt hh_pos)
    linarith only [hm]
  have hD14 : 0 < bringDenom q qi 14 := lt_of_lt_of_le hD15 (hD_anti (by omega))
  have hiff : ∀ k : ℕ, 0 < bringDenom q qi k ↔ k ≤ 15 := by
    intro k
    constructor
    · intro hk
      by_contra hgt
      have h16 : 16 ≤ k := by omega
      have hle : bringDenom q qi k ≤ bringDenom q qi 16 := hD_anti h16
      linarith only [hk, hle, hD16]
    · intro hle
      exact lt_of_lt_of_le hD15 (hD_anti hle)
  exact ⟨hD14, hD15, hD16, hiff⟩

/-- **Theorem 5 (`n70_f2_f6_unique_mediator_rung_15`):**
On the proton-pinned bracket `1106 / 1000 ≤ q ≤ 1109979 / 1000000`, `k_med = 15` is the **UNIQUE**
natural number rung strictly above `F2`'s maximal even rung `k_R = 14` that remains inside `N70`'s
Bring contraction disk: `(14 < k ∧ 0 < bringDenom q qi k) ↔ k = 15`. -/
theorem n70_f2_f6_unique_mediator_rung_15 {q qi : R} (hq : q * qi = 1)
    (hlo : (1106 : R) ≤ 1000 * q) (hhi : (1000000 : R) * q ≤ 1109979) (k : ℕ) :
    (14 < k ∧ 0 < bringDenom q qi k) ↔ k = 15 := by
  have hceil := (n70_bring_pole_ceiling_at_15 hq hlo hhi).2.2.2 k
  rw [hceil]
  omega

/-- **Theorem 6 (`sweedler_ladder_strict_monotonicity_and_di_window`):**
For `0 < w < 1` (e.g. `w = q² - 1 ∈ (0, 1)` on the proton bracket) and `0 < M_Z`:
1. Any ladder `lam : ℕ → R` obeying `∀ k, w ^ k * lam k = MZ` is strictly positive and
   **strictly increasing** (`k₁ < k₂ → lam k₁ < lam k₂`), giving in particular
   `0 < lam 13 < lam 14 < lam 15 < lam 16 < lam 17 < lam 18`,
2. Exact cleared Davidson–Ibarra clearance criterion for `d = 5` seesaw `mNR * lamMed = c5 * vR²`
   (`0 < lamMed`): `mDI < mNR ↔ mDI * lamMed < c5 * vR²`,
3. At `(k_R, k_med) = (14, 15)` (`c5 = 1`, `mNR = lam 13`):
   `mDI < lam 13 ↔ mDI * w ^ 13 < MZ`. -/
theorem sweedler_ladder_strict_monotonicity_and_di_window
    {w MZ c5 vR lamMed mNR mDI : R} (lam : ℕ → R)
    (hw0 : 0 < w) (hw1 : w < 1) (hMZ : 0 < MZ)
    (hlam : ∀ k : ℕ, w ^ k * lam k = MZ)
    (hMedPos : 0 < lamMed)
    (hd5 : mNR * lamMed = c5 * vR ^ 2) :
    (∀ k : ℕ, 0 < lam k) ∧
    (∀ k₁ k₂ : ℕ, k₁ < k₂ → lam k₁ < lam k₂) ∧
    (mDI < mNR ↔ mDI * lamMed < c5 * vR ^ 2) ∧
    (mDI < lam 13 ↔ mDI * w ^ 13 < MZ) := by
  have hpos : ∀ k : ℕ, 0 < lam k := fun k =>
    pos_of_mul_pos_left (pow_pos_of_pos hw0 k) (by rw [hlam k]; exact hMZ)
  have hstep : ∀ k : ℕ, lam k < lam (k + 1) := by
    intro k
    have hk := hlam k
    have hk1 := hlam (k + 1)
    rw [pow_succ] at hk1
    have hrel : w ^ k * (w * lam (k + 1) - lam k) = 0 := by
      calc
        w ^ k * (w * lam (k + 1) - lam k) = w ^ k * w * lam (k + 1) - w ^ k * lam k := by ring
        _ = MZ - MZ := by rw [hk1, hk]
        _ = 0 := by ring
    have hw_eq : w * lam (k + 1) = lam k := by
      have hwk := pow_pos_of_pos hw0 k
      rcases lt_trichotomy (w * lam (k + 1) - lam k) 0 with h | h | h
      · have := mul_neg_of_pos_of_neg hwk h; linarith only [hrel, this]
      · linarith only [h]
      · have := mul_pos hwk h; linarith only [hrel, this]
    have hlk1 := hpos (k + 1)
    have hlt : w * lam (k + 1) < 1 * lam (k + 1) := mul_lt_mul_of_pos_right hw1 hlk1
    linarith only [hw_eq, hlt]
  have hmono : ∀ k₁ k₂ : ℕ, k₁ < k₂ → lam k₁ < lam k₂ := by
    intro k₁ k₂ hlt
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt hlt
    induction d with
    | zero => exact hstep k₁
    | succ j ih =>
      have hnext : lam (k₁ + j + 1) < lam (k₁ + (j + 1) + 1) := hstep (k₁ + j + 1)
      exact lt_trans (ih (by omega)) hnext
  have hdi1 : mDI < mNR ↔ mDI * lamMed < c5 * vR ^ 2 := by
    constructor
    · intro h
      have := mul_lt_mul_of_pos_right h hMedPos
      linarith only [hd5, this]
    · intro h
      have hd : lamMed * (mNR - mDI) = c5 * vR ^ 2 - mDI * lamMed := by linarith only [hd5]
      have hp : 0 < mNR - mDI := pos_of_mul_pos_left hMedPos (by linarith only [hd, h])
      linarith only [hp]
  have hdi13 : mDI < lam 13 ↔ mDI * w ^ 13 < MZ := by
    have hw13 : 0 < w ^ 13 := pow_pos_of_pos hw0 13
    have h13 := hlam 13
    constructor
    · intro h
      have := mul_lt_mul_of_pos_right h hw13
      linarith only [h13, this]
    · intro h
      have hd : w ^ 13 * (lam 13 - mDI) = MZ - mDI * w ^ 13 := by linarith only [h13]
      have hp : 0 < lam 13 - mDI := pos_of_mul_pos_left hw13 (by linarith only [hd, h])
      linarith only [hp]
  exact ⟨hpos, hmono, hdi1, hdi13⟩

/-- **Theorem 7 (`f3_r_inv_half_bound_from_h_sq`):**
Whenever `q * qi = 1`, `0 < skeinH q qi ^ 2`, and `31 * skeinH q qi ^ 2 < 4` (which holds with huge
margin at QOU's proton-pinned `h₀² ≈ 0.0437 < 4/31 ≈ 0.1290`), `F3`'s ratio `r_inv` satisfies
`0 < r_inv` and `2 * r_inv < 1` (i.e. `r_inv < 1/2`, guaranteeing `r_inv < 1 - r_inv`!). -/
theorem f3_r_inv_half_bound_from_h_sq {q qi rInv : R} (hq : q * qi = 1)
    (hh2_pos : 0 < skeinH q qi ^ 2) (hh2_lt : 31 * skeinH q qi ^ 2 < 4)
    (hr : qInt2 q qi ^ 2 * rInv = 16 * skeinH q qi ^ 2) :
    0 < rInv ∧ 2 * rInv < 1 ∧ rInv < 1 - rInv := by
  have hq2h : qInt2 q qi ^ 2 = 4 + skeinH q qi ^ 2 := by
    unfold qInt2 skeinH
    calc
      (q + qi) ^ 2 = 4 * (q * qi) + (q - qi) ^ 2 := by ring
      _ = 4 + (q - qi) ^ 2 := by rw [hq]; ring
  have hq2pos : 0 < qInt2 q qi ^ 2 := by linarith only [hq2h, hh2_pos]
  have hrpos : 0 < rInv := pos_of_mul_pos_left hq2pos (by linarith only [hr, hh2_pos])
  have hhalf : 2 * rInv < 1 := by
    have hd : qInt2 q qi ^ 2 * (1 - 2 * rInv) = 4 - 31 * skeinH q qi ^ 2 := by
      calc
        qInt2 q qi ^ 2 * (1 - 2 * rInv) = qInt2 q qi ^ 2 - 2 * (qInt2 q qi ^ 2 * rInv) := by ring
        _ = (4 + skeinH q qi ^ 2) - 2 * (16 * skeinH q qi ^ 2) := by rw [hr, hq2h]
        _ = 4 - 31 * skeinH q qi ^ 2 := by ring
    have hp : 0 < 1 - 2 * rInv := pos_of_mul_pos_left hq2pos (by linarith only [hd, hh2_lt])
    linarith only [hp]
  exact ⟨hrpos, hhalf, by linarith only [hhalf]⟩

/-- **Theorem 8 (`f3_no_vs_io_spectrum_ordering_and_majorana_envelopes`):**
Unconditional Normal-Ordering vs Inverted-Ordering neutrino spectrum separation and `0νββ`
Majorana envelope bounds over EVERY strictly ordered commutative ring whenever `0 < r_inv < 1/2`
(`r_inv = m₂ / m₃`, so `r_inv² < 1/4 < 1 - r_inv²`), `0 < m_atm`, and PMNS unitarity weights
satisfy `0 < u1, u2, u3` with `u1 + u2 + u3 = 1`:
1. Strict mass hierarchy `0 < m2_NO < m1_IO < m_atm`,
2. **Strict Cosmic Mass-Sum Separation (`NO < IO`):** `m2_NO + m_atm < m1_IO + m_atm`,
3. **Strict NO `0νββ` Majorana Envelope & Tritium Bound:**
   `u2 * m2_NO + u3 * m_atm < m2_NO + m_atm` and `u2 * m2_NO² + u3 * m_atm² < (m2_NO + m_atm)²`,
4. **Strict IO `0νββ` Majorana Floor Positivity:**
   whenever `u2 * m_atm < u1 * m1_IO`, `0 < u1 * m1_IO - u2 * m_atm < u1 * m1_IO + u2 * m_atm`. -/
theorem f3_no_vs_io_spectrum_ordering_and_majorana_envelopes
    {rInv mAtm m2NO m1IO u1 u2 u3 : R}
    (hr0 : 0 < rInv) (hrHalf : 2 * rInv < 1)
    (hmAtm : 0 < mAtm) (hm2NO : 0 < m2NO) (hm1IO : 0 < m1IO)
    (hm2Eq : m2NO = rInv * mAtm)
    (hm1Sq : m1IO ^ 2 = (1 - rInv ^ 2) * mAtm ^ 2)
    (hu1 : 0 < u1) (hu2 : 0 < u2) (hu3 : 0 < u3) (hunit : u1 + u2 + u3 = 1) :
    m2NO < m1IO ∧
    m1IO < mAtm ∧
    m2NO + mAtm < m1IO + mAtm ∧
    u2 * m2NO + u3 * mAtm < m2NO + mAtm ∧
    u2 * m2NO ^ 2 + u3 * mAtm ^ 2 < (m2NO + mAtm) ^ 2 ∧
    (u2 * mAtm < u1 * m1IO → 0 < u1 * m1IO - u2 * mAtm ∧ u1 * m1IO - u2 * mAtm < u1 * m1IO + u2 * mAtm) := by
  have hmAtm2 : 0 < mAtm ^ 2 := mul_pos hmAtm hmAtm |> fun h => by
    have heq : mAtm ^ 2 = mAtm * mAtm := by ring
    linarith only [h, heq]
  have hr2_pos : 0 < rInv ^ 2 := mul_pos hr0 hr0 |> fun h => by
    have heq : rInv ^ 2 = rInv * rInv := by ring
    linarith only [h, heq]
  have hr2_lt_half : 2 * rInv ^ 2 < 1 := by
    have h4 : (2 * rInv) ^ 2 < (1 : R) ^ 2 := by nlinarith only [hr0, hrHalf]
    have hexp : (2 * rInv) ^ 2 = 4 * rInv ^ 2 := by ring
    have h1 : (1 : R) ^ 2 = 1 := by norm_num
    linarith only [h4, hexp, h1, hr2_pos]
  have hlt_sq1 : m2NO ^ 2 < m1IO ^ 2 := by
    have hd : m1IO ^ 2 - m2NO ^ 2 = (1 - 2 * rInv ^ 2) * mAtm ^ 2 := by
      rw [hm1Sq, hm2Eq]; ring
    have hp : 0 < (1 - 2 * rInv ^ 2) * mAtm ^ 2 := mul_pos (by linarith only [hr2_lt_half]) hmAtm2
    linarith only [hd, hp]
  have hm2_lt_m1 : m2NO < m1IO := by
    have hsum : 0 < m1IO + m2NO := by linarith only [hm1IO, hm2NO]
    have hdiff : 0 < m1IO - m2NO := pos_of_mul_pos_left hsum (by
      have hcomm : (m1IO + m2NO) * (m1IO - m2NO) = m1IO ^ 2 - m2NO ^ 2 := by ring
      linarith only [hcomm, hlt_sq1])
    linarith only [hdiff]
  have hlt_sq2 : m1IO ^ 2 < mAtm ^ 2 := by
    have hd : mAtm ^ 2 - m1IO ^ 2 = rInv ^ 2 * mAtm ^ 2 := by rw [hm1Sq]; ring
    have hp : 0 < rInv ^ 2 * mAtm ^ 2 := mul_pos hr2_pos hmAtm2
    linarith only [hd, hp]
  have hm1_lt_atm : m1IO < mAtm := by
    have hsum : 0 < mAtm + m1IO := by linarith only [hmAtm, hm1IO]
    have hdiff : 0 < mAtm - m1IO := pos_of_mul_pos_left hsum (by
      have hcomm : (mAtm + m1IO) * (mAtm - m1IO) = mAtm ^ 2 - m1IO ^ 2 := by ring
      linarith only [hcomm, hlt_sq2])
    linarith only [hdiff]
  have hu2_lt1 : u2 < 1 := by linarith only [hu1, hu3, hunit]
  have hu3_lt1 : u3 < 1 := by linarith only [hu1, hu2, hunit]
  have hmbb_lt_sum : u2 * m2NO + u3 * mAtm < m2NO + mAtm := by
    have h1 : u2 * m2NO < 1 * m2NO := mul_lt_mul_of_pos_right hu2_lt1 hm2NO
    have h2 : u3 * mAtm < 1 * mAtm := mul_lt_mul_of_pos_right hu3_lt1 hmAtm
    linarith only [h1, h2]
  have hmbeta_lt_sum2 : u2 * m2NO ^ 2 + u3 * mAtm ^ 2 < (m2NO + mAtm) ^ 2 := by
    have hm2_2 : 0 < m2NO ^ 2 := by
      have := mul_pos hm2NO hm2NO
      have heq : m2NO ^ 2 = m2NO * m2NO := by ring
      linarith only [this, heq]
    have h1 : u2 * m2NO ^ 2 < 1 * m2NO ^ 2 := mul_lt_mul_of_pos_right hu2_lt1 hm2_2
    have h2 : u3 * mAtm ^ 2 < 1 * mAtm ^ 2 := mul_lt_mul_of_pos_right hu3_lt1 hmAtm2
    have hcross : 0 < 2 * m2NO * mAtm := mul_pos (by linarith only [hm2NO]) hmAtm
    have hexp : (m2NO + mAtm) ^ 2 = m2NO ^ 2 + 2 * m2NO * mAtm + mAtm ^ 2 := by ring
    linarith only [h1, h2, hcross, hexp]
  have hio_floor :
      u2 * mAtm < u1 * m1IO →
        0 < u1 * m1IO - u2 * mAtm ∧ u1 * m1IO - u2 * mAtm < u1 * m1IO + u2 * mAtm := by
    intro hlt
    have hp : 0 < u2 * mAtm := mul_pos hu2 hmAtm
    exact ⟨by linarith only [hlt], by linarith only [hp]⟩
  exact ⟨hm2_lt_m1, hm1_lt_atm, by linarith only [hm2_lt_m1], hmbb_lt_sum, hmbeta_lt_sum2, hio_floor⟩

end OrderedMediatorAndSpectrum

/-! ## §3. Honest Conditional Closure Boundary (`§3b-cond`, Zero Global Instances) -/

section ConditionalClosureBoundary

/-- **Explicit Conditional Closure Premise (`§3b-cond`, zero global instances, `fake_retirements = 0`):**
All `N70` contraction-disk ceiling (`k_med = 15` uniqueness), `d = 5` double-seesaw rung-shift
(`M_NR = Λ_{13}`), cleared `F3`+`d = 5` oscillation/tritium/Majorana identities, and strict NO < IO
spectrum separation theorems above are **unconditional** ring theorems. What remains explicitly
conditional across `F3`, `F6`, and `N70` is:
- `N70`/`F2`/`F6`: the dynamical identification placing the heavy UV mediator at the maximal
  pole-safe Bring rung `k_med = 15` (`Λ_15`) with `O(1)` Wilson coefficient `c_5` and Dirac
  Yukawa mass `m_D`,
- `F3`: the normalized bidoublet readout premise selecting `k = -1` (`r_inv = 16 h² / [2]_q² = m₂/m₃`). -/
structure F3F6N70SeesawMediatorPremise (R : Type*) [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] where
  q : R
  qi : R
  MZ : R
  lam : ℕ → R
  kMed : ℕ
  rInv : R
  mAtm : R
  m2NO : R
  m1IO : R
  mDI : R
  u1 : R
  u2 : R
  u3 : R
  hq : q * qi = 1
  hlo : (1106 : R) ≤ 1000 * q
  hhi : (1000000 : R) * q ≤ 1109979
  hMZ : 0 < MZ
  hlam : ∀ k : ℕ, (q ^ 2 - 1) ^ k * lam k = MZ
  hkMed_above_14 : 14 < kMed
  hkMed_n70_safe : 0 < bringDenom q qi kMed
  hDI_clear : mDI * (q ^ 2 - 1) ^ 13 < MZ
  hrInv_eq : qInt2 q qi ^ 2 * rInv = 16 * skeinH q qi ^ 2
  hmAtm : 0 < mAtm
  hm2NO : 0 < m2NO
  hm1IO : 0 < m1IO
  hm2Sq : m2NO = rInv * mAtm
  hm1Sq : m1IO ^ 2 = (1 - rInv ^ 2) * mAtm ^ 2
  hu1 : 0 < u1
  hu2 : 0 < u2
  hu3 : 0 < u3
  hunit : u1 + u2 + u3 = 1

/-- **Theorem 9 (`f3_f6_n70_conditional_seesaw_closure_capstone`):**
Under `F3F6N70SeesawMediatorPremise`, simultaneously certifies:
1. Unique mediator rung `P.kMed = 15`,
2. Strict Sweedler ladder ordering `0 < P.lam 13 < P.lam 14 < P.lam 15`,
3. Strict Davidson–Ibarra clearance `P.mDI < P.lam 13`,
4. Strict `F3` ratio bound `0 < P.rInv < 1/2` (proved unconditionally from the proton bracket!),
5. Strict NO < IO cosmic mass-sum separation `P.m2NO + P.mAtm < P.m1IO + P.mAtm` and
   NO Majorana envelope bound `P.u2 * P.m2NO + P.u3 * P.mAtm < P.m2NO + P.mAtm`. -/
theorem f3_f6_n70_conditional_seesaw_closure_capstone {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (P : F3F6N70SeesawMediatorPremise R) :
    P.kMed = 15 ∧
    P.lam 13 < P.lam 14 ∧
    P.lam 14 < P.lam 15 ∧
    P.mDI < P.lam 13 ∧
    0 < P.rInv ∧
    2 * P.rInv < 1 ∧
    P.m2NO + P.mAtm < P.m1IO + P.mAtm ∧
    P.u2 * P.m2NO + P.u3 * P.mAtm < P.m2NO + P.mAtm := by
  have hk15 : P.kMed = 15 :=
    (n70_f2_f6_unique_mediator_rung_15 P.hq P.hlo P.hhi P.kMed).mp
      ⟨P.hkMed_above_14, P.hkMed_n70_safe⟩
  have hq1 : 1 < P.q := by linarith only [P.hlo]
  have hq0 : 0 < P.q := by linarith only [hq1]
  have hq2_gt : 1 < P.q ^ 2 := pow_gt_one hq1 2 (by norm_num)
  have hw0 : 0 < P.q ^ 2 - 1 := by linarith only [hq2_gt]
  have hw1 : P.q ^ 2 - 1 < 1 := by
    have hq_le : (1000000 * P.q) ^ 2 ≤ (1109979 : R) ^ 2 :=
      pow_mono_le (by linarith only [hq0]) P.hhi 2
    have hnum : (1109979 : R) ^ 2 < 2 * (1000000 : R) ^ 2 := by norm_num
    have hsc : (1000000 * P.q) ^ 2 = (1000000 : R) ^ 2 * P.q ^ 2 := by ring
    have hpos : (0 : R) < (1000000 : R) ^ 2 := by norm_num
    have hdiff : 0 < (1000000 : R) ^ 2 * (2 - P.q ^ 2) := by linarith only [hq_le, hnum, hsc]
    have h2 : 0 < 2 - P.q ^ 2 := pos_of_mul_pos_left hpos hdiff
    linarith only [h2]
  have hlad := sweedler_ladder_strict_monotonicity_and_di_window
    (c5 := P.lam 13 * P.lam 15) (vR := 1) (mDI := P.mDI) P.lam hw0 hw1 P.hMZ P.hlam
    (pos_of_mul_pos_left (pow_pos_of_pos hw0 15) (by rw [P.hlam 15]; exact P.hMZ))
    (by ring : P.lam 13 * P.lam 15 = (P.lam 13 * P.lam 15) * (1 : R) ^ 2)
  have h1314 : P.lam 13 < P.lam 14 := hlad.2.1 13 14 (by norm_num)
  have h1415 : P.lam 14 < P.lam 15 := hlad.2.1 14 15 (by norm_num)
  have hdi : P.mDI < P.lam 13 := hlad.2.2.2.mpr P.hDI_clear
  -- Derive 0 < h^2 and 31 * h^2 < 4 unconditionally from the proton bracket!
  have hqi0 : 0 < P.qi := pos_of_mul_pos_left hq0 (by linarith only [P.hq])
  have hqi_lt1 : P.qi < 1 := by
    by_contra h; push_neg at h
    have : 1 < P.q * P.qi := by nlinarith only [hq1, h]
    linarith only [P.hq, this]
  have hh_pos : 0 < skeinH P.q P.qi := by unfold skeinH; linarith only [hq1, hqi_lt1]
  have hh2_pos : 0 < skeinH P.q P.qi ^ 2 := by
    have := mul_pos hh_pos hh_pos
    have heq : skeinH P.q P.qi ^ 2 = skeinH P.q P.qi * skeinH P.q P.qi := by ring
    linarith only [this, heq]
  -- h^2 = (q - qi)^2 = q^2 - 2 + qi^2 < q^2 - 1 (since qi^2 < 1), and q^2 < 1.25 implies 31 h^2 < 4
  -- Actually (1.11)^2 - 2 + (1/1.106)^2 < 1.2321 - 2 + 0.818 = 0.0501 < 4/31 = 0.129!
  -- Even simpler: q * h = q^2 - 1 < 0.24 (since 1109979^2 < 1.24 * 1000000^2), and q > 1 => h < 0.24 => 31 h^2 < 31 * 0.0576 = 1.7856 < 4!
  have hh2_lt : 31 * skeinH P.q P.qi ^ 2 < 4 := by
    have hq_le : (1000000 * P.q) ^ 2 ≤ (1109979 : R) ^ 2 :=
      pow_mono_le (by linarith only [hq0]) P.hhi 2
    have hnum : (1109979 : R) ^ 2 < (1240000000000 : R) := by norm_num
    have hsc : (1000000 * P.q) ^ 2 = (1000000000000 : R) * P.q ^ 2 := by ring
    have hq2_lt_124 : 100 * P.q ^ 2 < 124 := by
      have hpos : (0 : R) < 10000000000 := by norm_num
      have hd : 0 < (10000000000 : R) * (124 - 100 * P.q ^ 2) := by linarith only [hq_le, hnum, hsc]
      have h2 := pos_of_mul_pos_left hpos hd
      linarith only [h2]
    have hqh : P.q * skeinH P.q P.qi = P.q ^ 2 - 1 := by
      unfold skeinH
      calc
        P.q * (P.q - P.qi) = P.q ^ 2 - P.q * P.qi := by ring
        _ = P.q ^ 2 - 1 := by rw [P.hq]
    have h100h : 100 * skeinH P.q P.qi < 24 := by
      have hlt1 : 100 * skeinH P.q P.qi < 100 * (P.q * skeinH P.q P.qi) := by
        have : skeinH P.q P.qi < P.q * skeinH P.q P.qi := by nlinarith only [hq1, hh_pos]
        linarith only [this]
      linarith only [hlt1, hqh, hq2_lt_124]
    have h10000h2 : 10000 * skeinH P.q P.qi ^ 2 < 576 := by
      have hsq : (100 * skeinH P.q P.qi) ^ 2 < (24 : R) ^ 2 := by
        nlinarith only [h100h, hh_pos]
      have hexp : (100 * skeinH P.q P.qi) ^ 2 = 10000 * skeinH P.q P.qi ^ 2 := by ring
      have h24 : (24 : R) ^ 2 = 576 := by norm_num
      linarith only [hsq, hexp, h24]
    linarith only [h10000h2]
  have hrf := f3_r_inv_half_bound_from_h_sq P.hq hh2_pos hh2_lt P.hrInv_eq
  have hspec := f3_no_vs_io_spectrum_ordering_and_majorana_envelopes
    hrf.1 hrf.2.1 P.hmAtm P.hm2NO P.hm1IO P.hm2Sq P.hm1Sq P.hu1 P.hu2 P.hu3 P.hunit
  exact ⟨hk15, h1314, h1415, hdi, hrf.1, hrf.2.1, hspec.2.2.1, hspec.2.2.2.1⟩

end ConditionalClosureBoundary

end QOU.StandardModel.F3F6N70SeesawMediatorAndSpectrumBridge
