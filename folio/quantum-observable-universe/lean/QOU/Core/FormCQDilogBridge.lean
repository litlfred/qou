/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Form C Quantum-Dilogarithm Second Difference & Two-Loop Cubic Ordered-Ring Bounds (`[CommRing R]`)

Pure ring-first (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
zero `ℝ`/`ℂ`, zero `[Field]`, zero `Matrix`, zero `sorry`, zero empirical literals) algebraic core
bridging `Published3.IsQuantumDilogarithm` (`Ψ(λ x) = (1 - x) Ψ(x)`) and the algebraic core of
PR `#18439` (*Two-loop `1/α` independence*):

1. **Per-Mode Quantum-Dilogarithm Second Modular Difference (`qDilog_second_mod_diff_term`,
   `modular_pow_eq_qInt_cleared`):**
   Over every `[CommRing R]` with `q * qi = 1` and modular eigenvalue `λ = qi²`:
   - `1 - 2 λⁿ + λ^(2n) = (1 - λⁿ)²` (so dividing the `n`-th term of the `q`-oscillator log
     series `L(x) - 2 L(λ x) + L(λ² x)` by `1 - λⁿ` recovers `1 - λⁿ`, the exact per-mode
     Form C Bose kernel `log((1 - λ x)/(1 - x))`),
   - `qⁿ (1 - (qi²)ⁿ) = qⁿ - qiⁿ = (q - qi) * qIntSum q qi n`, where
     `qIntSum q qi n := ∑_{k < n} q^(n - 1 - k) qi^k` is the division-free balanced `q`-integer.
2. **Ordered-Ring Core of PR `#18439` (`twoLoopCubic_ordered_ring_bounds`):**
   Over every strictly ordered commutative ring `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
   with `1 < q` and `q * qi = 1`:
   - `qIntSum q qi 3 = (q - qi)² + 3` (`[3]_q = h² + 3`),
   - `(q - qi)² + 3 ≤ qIntSum q qi n` for every `3 ≤ n` (monotonicity of balanced `q`-integers),
   - `9 * q ≤ q * qIntSum q qi 9 * qIntSum q qi 10` and
     `(q - qi)² + 3 ≤ q * qIntSum q qi 9 * qIntSum q qi 10`,
   - **Cubic Coefficient Injectivity (`twoLoopCubic_coeff_injective`):** for any `0 < α` and
     `T, H, h2, c₁, c₂ : R`, if `α` solves `twoLoopCubic T H h2 c₁ α = 0` and
     `twoLoopCubic T H h2 c₂ α = 0`, then `c₁ = c₂`.

-- Ref: [faddeev-kashaev1994] L. D. Faddeev and R. M. Kashaev, Quantum dilogarithm, Mod. Phys. Lett. A 9 (1994) 427–434.
-- Ref: [fock-goncharov2009] V. V. Fock and A. B. Goncharov, The quantum dilogarithm and representations of quantum cluster varieties, Invent. Math. 175 (2009) 223–286.
-/

set_option autoImplicit false

namespace QOU.Core.FormCQDilogBridge

section RingAlgebra

variable {R : Type*} [CommRing R]

/-- Division-free balanced `q`-integer `[n]_q = q^{n-1} + q^{n-3} + ⋯ + q^{-(n-1)}`
defined recursively over any `[CommRing R]` (zero division). -/
def qIntBalRec (q qi : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | n + 2 => q ^ (n + 1) + qi ^ (n + 1) + qIntBalRec q qi n

/-- Fundamental `q`-integer clearing identity `(q - qi) * [n]_q = qⁿ - qiⁿ` over any
`[CommRing R]` with `q * qi = 1`. -/
theorem h_mul_qIntBalRec {q qi : R} (hq : q * qi = 1) (n : ℕ) :
    (q - qi) * qIntBalRec q qi n = q ^ n - qi ^ n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    match n with
    | 0 =>
      simp [qIntBalRec]
    | 1 =>
      simp [qIntBalRec]
    | m + 2 =>
      unfold qIntBalRec
      rw [mul_add, ih m (by omega)]
      linear_combination (qi ^ m - q ^ m) * hq

/-- **Per-Mode Quantum-Dilogarithm Second Modular Difference (`qDilog_second_mod_diff_term`):**
Over every `[CommRing R]`, for every `λ : R` and `n : ℕ`:
1. `1 - 2 λⁿ + λ^(2n) = (1 - λⁿ)²` (so the second modular difference
   `L(x) - 2 L(λ x) + L(λ² x)` of the `Published3.IsQuantumDilogarithm` log series cancels
   the `q`-oscillator denominator `1 - λⁿ` termwise),
2. When `q * qi = 1` and `λ = qi²`, `qⁿ (1 - λⁿ) = (q - qi) * [n]_q`. -/
theorem qDilog_second_mod_diff_term {q qi : R} (hq : q * qi = 1) (n : ℕ) :
    let lam := qi ^ 2
    1 - 2 * lam ^ n + lam ^ (2 * n) = (1 - lam ^ n) ^ 2 ∧
    q ^ n * (1 - lam ^ n) = (q - qi) * qIntBalRec q qi n := by
  dsimp only
  constructor
  · have hsq : (qi ^ 2) ^ (2 * n) = ((qi ^ 2) ^ n) ^ 2 := by
      rw [mul_comm 2 n, pow_mul]
    rw [hsq]
    ring
  · rw [h_mul_qIntBalRec hq n]
    have hqn : q ^ n * qi ^ n = 1 := by
      rw [← mul_pow, hq, one_pow]
    have h2n : q ^ n * (qi ^ 2) ^ n = qi ^ n := by
      calc
        q ^ n * (qi ^ 2) ^ n = q ^ n * (qi ^ n * qi ^ n) := by
          rw [← pow_mul, mul_comm 2 n, pow_mul, sq]
        _ = (q ^ n * qi ^ n) * qi ^ n := by ring
        _ = 1 * qi ^ n := by rw [hqn]
        _ = qi ^ n := one_mul _
    linear_combination -h2n

/-- Exact balanced `[3]_q = (q - qi)² + 3` identity over any `[CommRing R]` with `q * qi = 1`. -/
theorem qIntBalRec_three {q qi : R} (hq : q * qi = 1) :
    qIntBalRec q qi 3 = (q - qi) ^ 2 + 3 := by
  simp only [qIntBalRec]
  linear_combination 2 * hq

/-- Cleared two-loop Form C / Bring–Schwinger cubic polynomial
`P(T, H, h², c; α) = (c - H h²) α³ + H α² + T α - 1`
(equivalently `1/α = T + H α (1 - h² α) + c α²` cleared by `α`). -/
def twoLoopCubic (T H h2 c α : R) : R :=
  (c - H * h2) * α ^ 3 + H * α ^ 2 + T * α - 1

/-- Difference of two-loop cubics at identical `(T, H, h², α)` isolates `(c₁ - c₂) α³`. -/
theorem twoLoopCubic_sub (T H h2 c₁ c₂ α : R) :
    twoLoopCubic T H h2 c₁ α - twoLoopCubic T H h2 c₂ α = (c₁ - c₂) * α ^ 3 := by
  unfold twoLoopCubic
  ring

end RingAlgebra

section OrderedRingBounds

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma eq_zero_of_pos_mul_eq_zero {a x : R} (ha : 0 < a) (hax : a * x = 0) : x = 0 := by
  rcases lt_trichotomy x 0 with hx | hx | hx
  · have hneg : a * x < 0 := mul_neg_of_pos_of_neg ha hx
    linarith
  · exact hx
  · have hpos : 0 < a * x := mul_pos ha hx
    linarith

lemma qi_pos_of_one_lt {q qi : R} (hq1 : 1 < q) (hq : q * qi = 1) : 0 < qi := by
  rcases lt_trichotomy qi 0 with h | h | h
  · have hneg : q * qi < 0 := mul_neg_of_pos_of_neg (by linarith) h
    linarith
  · rw [h, mul_zero] at hq
    linarith
  · exact h

lemma qIntBalRec_nonneg {q qi : R} (hq1 : 1 < q) (hq : q * qi = 1) (n : ℕ) :
    0 ≤ qIntBalRec q qi n := by
  have hqi : 0 < qi := qi_pos_of_one_lt hq1 hq
  induction n using Nat.strongRecOn with
  | ind n ih =>
    match n with
    | 0 => simp [qIntBalRec]
    | 1 => simp [qIntBalRec]
    | m + 2 =>
      unfold qIntBalRec
      have hp1 : 0 ≤ q ^ (m + 1) := pow_nonneg (by linarith) _
      have hp2 : 0 ≤ qi ^ (m + 1) := pow_nonneg hqi.le _
      have hm : 0 ≤ qIntBalRec q qi m := ih m (by omega)
      linarith

lemma qIntBalRec_ge_one {q qi : R} (hq1 : 1 < q) (hq : q * qi = 1) {n : ℕ} (hn : 1 ≤ n) :
    1 ≤ qIntBalRec q qi n := by
  have hqi : 0 < qi := qi_pos_of_one_lt hq1 hq
  match n with
  | 0 => omega
  | 1 => simp [qIntBalRec]
  | m + 2 =>
    unfold qIntBalRec
    have hp1 : 1 ≤ q ^ (m + 1) := one_le_pow₀ (by linarith)
    have hp2 : 0 ≤ qi ^ (m + 1) := pow_nonneg hqi.le _
    have hm : 0 ≤ qIntBalRec q qi m := qIntBalRec_nonneg hq1 hq m
    linarith

lemma qIntBalRec_ge_three_hsq {q qi : R} (hq1 : 1 < q) (hq : q * qi = 1) :
    ∀ n : ℕ, 3 ≤ n → (q - qi) ^ 2 + 3 ≤ qIntBalRec q qi n := by
  have hqi : 0 < qi := qi_pos_of_one_lt hq1 hq
  have hqi_lt_one : qi < 1 := by
    by_contra h
    push_neg at h
    have hmul : 1 < q * qi := by nlinarith
    linarith
  intro n hn
  induction n using Nat.strongRecOn with
  | ind n ih =>
    match n with
    | 0 | 1 | 2 => omega
    | 3 =>
      rw [qIntBalRec_three hq]
    | 4 =>
      have h4 : qIntBalRec q qi 4 = q ^ 3 + qi ^ 3 + (q + qi) := by
        simp only [qIntBalRec]
        ring
      rw [h4]
      have hq_sq : q ^ 2 < q ^ 3 := by
        have hpos : 0 < q ^ 2 := pow_pos (by linarith) 2
        nlinarith
      have hqi3 : 0 ≤ qi ^ 3 := pow_nonneg hqi.le 3
      have hdiff : q ^ 3 + qi ^ 3 + (q + qi) - ((q - qi) ^ 2 + 3) =
          (q ^ 3 - q ^ 2) + (q - 1) + (qi ^ 3 - qi ^ 2 + qi) := by
        linear_combination 2 * hq
      have htail : 0 ≤ qi ^ 3 - qi ^ 2 + qi := by
        have h1 : qi ^ 2 ≤ qi := by nlinarith
        linarith
      linarith
    | m + 5 =>
      unfold qIntBalRec
      have hprev : (q - qi) ^ 2 + 3 ≤ qIntBalRec q qi (m + 3) := ih (m + 3) (by omega) (by omega)
      have hp1 : 0 ≤ q ^ (m + 4) := pow_nonneg (by linarith) _
      have hp2 : 0 ≤ qi ^ (m + 4) := pow_nonneg hqi.le _
      linarith

/-- **Ordered-Ring Core of PR `#18439` (`twoLoopCubic_ordered_ring_bounds`):**
Over every strictly ordered commutative ring `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
with `1 < q` and `q * qi = 1`:
1. `[3]_q = (q - qi)² + 3`,
2. `(q - qi)² + 3 ≤ [n]_q` for every `3 ≤ n`,
3. `(q - qi)² + 3 ≤ q · [9]_q · [10]_q` and `9 * q ≤ q · [9]_q · [10]_q`,
4. **Cubic Coefficient Injectivity:** if `0 < α` solves `twoLoopCubic T H h2 c₁ α = 0` and
   `twoLoopCubic T H h2 c₂ α = 0`, then `c₁ = c₂`. -/
theorem twoLoopCubic_ordered_ring_bounds {q qi : R} (hq1 : 1 < q) (hq : q * qi = 1) :
    qIntBalRec q qi 3 = (q - qi) ^ 2 + 3 ∧
    (∀ n : ℕ, 3 ≤ n → (q - qi) ^ 2 + 3 ≤ qIntBalRec q qi n) ∧
    ((q - qi) ^ 2 + 3 ≤ q * qIntBalRec q qi 9 * qIntBalRec q qi 10 ∧
      9 * q ≤ q * qIntBalRec q qi 9 * qIntBalRec q qi 10) ∧
    (∀ T H h2 c₁ c₂ α : R, 0 < α →
      twoLoopCubic T H h2 c₁ α = 0 → twoLoopCubic T H h2 c₂ α = 0 → c₁ = c₂) := by
  have hmono := qIntBalRec_ge_three_hsq hq1 hq
  have h9 := hmono 9 (by omega)
  have h10 := hmono 10 (by omega)
  have hsq : 0 ≤ (q - qi) ^ 2 := sq_nonneg (q - qi)
  have h9_ge3 : 3 ≤ qIntBalRec q qi 9 := by linarith
  have h10_ge3 : 3 ≤ qIntBalRec q qi 10 := by linarith
  have hq0 : 0 < q := by linarith
  have hprod_ge9 : 9 ≤ qIntBalRec q qi 9 * qIntBalRec q qi 10 := by nlinarith
  have h9q : 9 * q ≤ q * qIntBalRec q qi 9 * qIntBalRec q qi 10 := by
    have : q * 9 ≤ q * (qIntBalRec q qi 9 * qIntBalRec q qi 10) :=
      mul_le_mul_of_nonneg_left hprod_ge9 hq0.le
    linarith
  have hdom : (q - qi) ^ 2 + 3 ≤ q * qIntBalRec q qi 9 * qIntBalRec q qi 10 := by
    have h1 : (q - qi) ^ 2 + 3 ≤ q * qIntBalRec q qi 9 := by nlinarith
    have h2 : q * qIntBalRec q qi 9 ≤ q * qIntBalRec q qi 9 * qIntBalRec q qi 10 := by nlinarith
    linarith
  refine ⟨qIntBalRec_three hq, hmono, ⟨hdom, h9q⟩, ?_⟩
  intro T H h2 c₁ c₂ α hα h1 h2_eq
  have hsub : (c₁ - c₂) * α ^ 3 = 0 := by
    rw [← twoLoopCubic_sub T H h2 c₁ c₂ α, h1, h2_eq, sub_self]
  have hα3 : 0 < α ^ 3 := pow_pos hα 3
  have hmul : α ^ 3 * (c₁ - c₂) = 0 := by linarith [mul_comm (c₁ - c₂) (α ^ 3)]
  exact sub_eq_zero.mp (eq_zero_of_pos_mul_eq_zero hα3 hmul)

end OrderedRingBounds

end QOU.Core.FormCQDilogBridge
