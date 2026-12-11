/-
Copyright (c) 2026 litlfred. Released under CC BY 4.0.
-/
import QOU.Core.QHankelPochhammer

/-!
# Hahn–Exton series on cuts, over an ordered commutative ring (QHankel cut chain, stage 2)

Stage 2 of the cut-form rewrite of `QOU.Transcendental.Nuclear.QHankelOrthogonalityAndInversionReal`
(owner card 2026-12-11, "Cut forms, chain by chain"). Stated over an ordered commutative ring `K`
in which every positive element is a unit (`hU`), with `1/x` read as `Ring.inverse x`, and
`[Archimedean K]` where an index must be found. No `tsum`, no real number.

**Halving sequences.** A sequence `t` *halves from `N`* when `2 |t_{k+1}| ≤ |t_k|` for `k ≥ N`.
Such a sequence has terms below every positive tolerance (`abs_small_of_halves`), tails at most
twice their first term (`sum_Ico_abs_le_of_halves`), and Cauchy partial sums
(`sum_cauchy_of_halves`). `exists_pow_mul_le` finds, for `0 < Q < 1`, an `N` with `Q^N B ≤ c`.

**Hahn–Exton series.** With `h_j(y) = c_j yʲ` (`hahnExtonCoeff`) and `0 ≤ a < 1`:

* `hTerm_succ`: `(1 − Q^{j+1})(1 − a Qʲ) h_{j+1}(y) = −Q^{j+1} y · h_j(y)`;
* `hTerm_halves`: the terms halve from some index, at every `y`;
* `hahnExtonSum_cauchy`: the partial sums `S_n(y)` are Cauchy;
* `hahnExtonSum_stage_qdiff`: at every finite stage,
  `a S_{n+1}(Q²y) − (Q + a) S_{n+1}(Q y) + Q S_{n+1}(y) + Q² y S_{n+1}(Q y) = Q² y · h_n(Q y)`;
* `hahnExtonSum_qdiff_agree`: the left side gets below every positive tolerance, which is the
  Hahn–Exton `q`-difference equation on cuts.

The real file reads these at `K = ℝ`. No `sorry`, no axiom, no empirical input.
-/

noncomputable section

namespace QOU.Core.QHankelSeriesCut

open Finset QOU.Transcendental.Nuclear.QHankelReal

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-! ## Halving sequences -/

/-- `t` halves from `N`: `2 |t_{k+1}| ≤ |t_k|` for every `k ≥ N`. -/
def Halves (t : ℕ → K) (N : ℕ) : Prop := ∀ k, N ≤ k → 2 * |t (k + 1)| ≤ |t k|

theorem two_pow_mul_abs_le_of_halves {t : ℕ → K} {N : ℕ} (h : Halves t N) (d : ℕ) :
    2 ^ d * |t (N + d)| ≤ |t N| := by
  induction d with
  | zero => simp
  | succ d ih =>
    have := h (N + d) (Nat.le_add_right N d)
    rw [← add_assoc, pow_succ]
    nlinarith [pow_pos (two_pos : (0 : K) < 2) d, abs_nonneg (t (N + d + 1))]

/-- **The terms of a halving sequence get below every positive tolerance.** -/
theorem abs_small_of_halves [Archimedean K] {t : ℕ → K} {N : ℕ} (h : Halves t N) {ε : K}
    (hε : 0 < ε) : ∃ M, N ≤ M ∧ ∀ n, M ≤ n → |t n| ≤ ε := by
  obtain ⟨d, hd⟩ := Archimedean.arch |t N| hε
  have hd' : |t N| ≤ d * ε := by simpa [nsmul_eq_mul] using hd
  refine ⟨N + d, Nat.le_add_right N d, fun n hn => ?_⟩
  obtain ⟨e, rfl⟩ : ∃ e, n = N + (d + e) := ⟨n - N - d, by omega⟩
  have hg := two_pow_mul_abs_le_of_halves h (d + e)
  have hpow : (d : K) ≤ 2 ^ (d + e) := by
    have h1 : (d : K) < 2 ^ d := by exact_mod_cast Nat.lt_two_pow_self
    have h2 : (2 : K) ^ d ≤ 2 ^ (d + e) := pow_le_pow_right₀ (by norm_num) (Nat.le_add_right d e)
    linarith
  by_contra hc
  push_neg at hc
  have : (d : K) * ε < 2 ^ (d + e) * |t (N + (d + e))| := by
    calc (d : K) * ε ≤ 2 ^ (d + e) * ε := mul_le_mul_of_nonneg_right hpow hε.le
      _ < 2 ^ (d + e) * |t (N + (d + e))| := mul_lt_mul_of_pos_left hc (pow_pos two_pos _)
  linarith

/-- **Tail bound.** Past the halving index, `Σ_{k ∈ [n, m)} |t_k| ≤ 2 |t_n|`. -/
theorem sum_Ico_abs_le_of_halves {t : ℕ → K} {N : ℕ} (h : Halves t N) {n : ℕ} (hn : N ≤ n)
    (m : ℕ) : ∑ k ∈ Ico n m, |t k| ≤ 2 * |t n| := by
  have key : ∀ m, ∑ k ∈ Ico n m, |t k| ≤ 2 * |t n| - 2 * |t (max n m)| := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
      rcases le_or_gt (m + 1) n with hm | hm
      · rw [Finset.Ico_eq_empty_of_le hm, Finset.sum_empty, max_eq_left hm]; ring_nf; rfl
      · have hnm : n ≤ m := by omega
        rw [Finset.sum_Ico_succ_top hnm, max_eq_right hm.le]
        rw [max_eq_right hnm] at ih
        have := h m (hn.trans hnm)
        linarith
  have := key m
  have := abs_nonneg (t (max n m))
  linarith

/-- **The partial sums of a halving sequence are Cauchy.** -/
theorem sum_cauchy_of_halves [Archimedean K] (h2 : IsUnit (2 : K)) {t : ℕ → K} {N : ℕ}
    (h : Halves t N) {ε : K} (hε : 0 < ε) :
    ∃ M, ∀ n m, M ≤ n → n ≤ m → |∑ k ∈ range m, t k - ∑ k ∈ range n, t k| ≤ ε := by
  have e2 := Ring.mul_inverse_cancel (2 : K) h2
  have hi2 := QOU.Core.RingInverse.inverse_pos_of_pos (two_pos : (0 : K) < 2) h2
  obtain ⟨M, hNM, hM⟩ := abs_small_of_halves h (mul_pos hε hi2)
  refine ⟨M, fun n m hn hnm => ?_⟩
  rw [← Finset.sum_range_add_sum_Ico _ hnm, add_sub_cancel_left]
  calc |∑ k ∈ Ico n m, t k| ≤ ∑ k ∈ Ico n m, |t k| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ 2 * |t n| := sum_Ico_abs_le_of_halves h (hNM.trans hn) m
    _ ≤ 2 * (ε * Ring.inverse 2) := by have := hM n hn; nlinarith
    _ = ε := by linear_combination ε * e2

/-- For `0 < Q < 1`, any `B` and `c > 0`, some `N` has `Q^N B ≤ c`. -/
theorem exists_pow_mul_le [Archimedean K] {Q : K} (hQ0 : 0 < Q) (hQ1 : Q < 1) (B : K) {c : K}
    (hc : 0 < c) : ∃ N : ℕ, Q ^ N * B ≤ c := by
  set d := 1 - Q with hd
  have hd0 : 0 < d := by rw [hd]; linarith
  obtain ⟨N, hN⟩ := Archimedean.arch B (mul_pos hc hd0)
  have hN' : B ≤ N * (c * d) := by simpa [nsmul_eq_mul] using hN
  refine ⟨N, ?_⟩
  have hb : 1 + N * d ≤ (1 + d) ^ N := one_add_mul_le_pow (by linarith) N
  have hq : (1 + d) ^ N * Q ^ N ≤ 1 := by
    rw [← mul_pow]
    exact pow_le_one₀ (by nlinarith) (by rw [hd]; nlinarith)
  have hQN := (pow_pos hQ0 N).le
  have h1 : Q ^ N * (N * d) ≤ 1 := by nlinarith
  calc Q ^ N * B ≤ Q ^ N * (N * (c * d)) := mul_le_mul_of_nonneg_left hN' hQN
    _ = c * (Q ^ N * (N * d)) := by ring
    _ ≤ c * 1 := mul_le_mul_of_nonneg_left h1 hc.le
    _ = c := mul_one c

/-! ## The Hahn–Exton series -/

/-- The Hahn–Exton terms `h_j(y) = c_j yʲ`. -/
def hTerm (Q a y : K) (j : ℕ) : K := hahnExtonCoeff Q a j * y ^ j

/-- The partial sums `S_n(y) = Σ_{j<n} h_j(y)`. -/
def hahnExtonSum (Q a y : K) (n : ℕ) : K := ∑ j ∈ range n, hTerm Q a y j

theorem hahnDen_ge {Q a : K} (hQ0 : 0 < Q) (hQ1 : Q < 1) (ha0 : 0 ≤ a) (ha1 : a < 1) (j : ℕ) :
    (1 - Q) * (1 - a) ≤ (1 - Q ^ (j + 1)) * (1 - a * Q ^ j) := by
  have h1 : 1 - Q ≤ 1 - Q ^ (j + 1) := by
    have : Q ^ (j + 1) ≤ Q := pow_le_of_le_one hQ0.le hQ1.le (Nat.succ_ne_zero j)
    linarith
  have h2 : 1 - a ≤ 1 - a * Q ^ j := by
    have : Q ^ j ≤ 1 := pow_le_one₀ hQ0.le hQ1.le
    nlinarith
  exact mul_le_mul h1 h2 (by linarith) (by linarith)

theorem hahnDen_pos {Q a : K} (hQ0 : 0 < Q) (hQ1 : Q < 1) (ha0 : 0 ≤ a) (ha1 : a < 1) (j : ℕ) :
    0 < (1 - Q ^ (j + 1)) * (1 - a * Q ^ j) :=
  lt_of_lt_of_le (mul_pos (by linarith) (by linarith)) (hahnDen_ge hQ0 hQ1 ha0 ha1 j)

/-- **The term recursion** `(1 − Q^{j+1})(1 − a Qʲ) h_{j+1}(y) = −Q^{j+1} y · h_j(y)`. -/
theorem hTerm_succ {Q a : K} (hU : ∀ x : K, 0 < x → IsUnit x) (hQ0 : 0 < Q) (hQ1 : Q < 1)
    (ha0 : 0 ≤ a) (ha1 : a < 1) (y : K) (j : ℕ) :
    ((1 - Q ^ (j + 1)) * (1 - a * Q ^ j)) * hTerm Q a y (j + 1) =
      -(Q ^ (j + 1) * y) * hTerm Q a y j := by
  have hrec := hahnExtonCoeff_rec Q a j (hU _ (hahnDen_pos hQ0 hQ1 ha0 ha1 j))
  unfold hTerm
  linear_combination y ^ (j + 1) * hrec

/-- **The Hahn–Exton terms halve from some index, at every `y`.** -/
theorem hTerm_halves [Archimedean K] {Q a : K} (hU : ∀ x : K, 0 < x → IsUnit x) (hQ0 : 0 < Q)
    (hQ1 : Q < 1) (ha0 : 0 ≤ a) (ha1 : a < 1) (y : K) : ∃ N, Halves (hTerm Q a y) N := by
  obtain ⟨N, hN⟩ := exists_pow_mul_le hQ0 hQ1 (2 * |y|)
    (mul_pos (by linarith : (0 : K) < 1 - Q) (by linarith : (0 : K) < 1 - a))
  refine ⟨N, fun k hk => ?_⟩
  have hD := hahnDen_pos hQ0 hQ1 ha0 ha1 k
  have hDge := hahnDen_ge hQ0 hQ1 ha0 ha1 k
  have key : ((1 - Q ^ (k + 1)) * (1 - a * Q ^ k)) * |hTerm Q a y (k + 1)| =
      Q ^ (k + 1) * |y| * |hTerm Q a y k| := by
    rw [← abs_of_pos hD, ← abs_mul, hTerm_succ hU hQ0 hQ1 ha0 ha1 y k, abs_mul, abs_neg,
      abs_mul, abs_of_pos (pow_pos hQ0 _)]
  have hQk : Q ^ (k + 1) ≤ Q ^ N :=
    pow_le_pow_of_le_one hQ0.le hQ1.le (by omega)
  have hA := abs_nonneg (hTerm Q a y k)
  have hA1 := abs_nonneg (hTerm Q a y (k + 1))
  have hy := abs_nonneg y
  have h2 : 2 * (Q ^ (k + 1) * |y|) ≤ (1 - Q ^ (k + 1)) * (1 - a * Q ^ k) := by
    have : Q ^ (k + 1) * (2 * |y|) ≤ Q ^ N * (2 * |y|) :=
      mul_le_mul_of_nonneg_right hQk (by positivity)
    linarith
  refine le_of_mul_le_mul_left ?_ hD
  calc ((1 - Q ^ (k + 1)) * (1 - a * Q ^ k)) * (2 * |hTerm Q a y (k + 1)|)
      = 2 * (Q ^ (k + 1) * |y| * |hTerm Q a y k|) := by rw [← key]; ring
    _ = (2 * (Q ^ (k + 1) * |y|)) * |hTerm Q a y k| := by ring
    _ ≤ ((1 - Q ^ (k + 1)) * (1 - a * Q ^ k)) * |hTerm Q a y k| :=
        mul_le_mul_of_nonneg_right h2 hA

/-- **The Hahn–Exton partial sums are Cauchy** at every `y`. -/
theorem hahnExtonSum_cauchy [Archimedean K] {Q a : K} (hU : ∀ x : K, 0 < x → IsUnit x)
    (hQ0 : 0 < Q) (hQ1 : Q < 1) (ha0 : 0 ≤ a) (ha1 : a < 1) (y : K) {ε : K} (hε : 0 < ε) :
    ∃ M, ∀ n m, M ≤ n → n ≤ m → |hahnExtonSum Q a y m - hahnExtonSum Q a y n| ≤ ε := by
  obtain ⟨N, hN⟩ := hTerm_halves hU hQ0 hQ1 ha0 ha1 y
  exact sum_cauchy_of_halves (hU 2 two_pos) hN hε

/-- The termwise identity behind the `q`-difference equation. -/
theorem hTerm_comb {Q a : K} (hU : ∀ x : K, 0 < x → IsUnit x) (hQ0 : 0 < Q) (hQ1 : Q < 1)
    (ha0 : 0 ≤ a) (ha1 : a < 1) (y : K) (j : ℕ) :
    a * hTerm Q a (Q ^ 2 * y) (j + 1) - (Q + a) * hTerm Q a (Q * y) (j + 1) +
      Q * hTerm Q a y (j + 1) = -(Q ^ 2 * y * hTerm Q a (Q * y) j) := by
  have hrec := hahnExtonCoeff_rec Q a j (hU _ (hahnDen_pos hQ0 hQ1 ha0 ha1 j))
  unfold hTerm
  rw [mul_pow, mul_pow, mul_pow, ← pow_mul]
  linear_combination (Q * y ^ (j + 1)) * hrec

/-- **The finite-stage `q`-difference identity:**
`a S_{n+1}(Q²y) − (Q + a) S_{n+1}(Q y) + Q S_{n+1}(y) + Q² y S_{n+1}(Q y) = Q² y · h_n(Q y)`. -/
theorem hahnExtonSum_stage_qdiff {Q a : K} (hU : ∀ x : K, 0 < x → IsUnit x) (hQ0 : 0 < Q)
    (hQ1 : Q < 1) (ha0 : 0 ≤ a) (ha1 : a < 1) (y : K) (n : ℕ) :
    a * hahnExtonSum Q a (Q ^ 2 * y) (n + 1) - (Q + a) * hahnExtonSum Q a (Q * y) (n + 1) +
      Q * hahnExtonSum Q a y (n + 1) + Q ^ 2 * y * hahnExtonSum Q a (Q * y) (n + 1) =
      Q ^ 2 * y * hTerm Q a (Q * y) n := by
  induction n with
  | zero => simp [hahnExtonSum, hTerm]
  | succ n ih =>
    have hc := hTerm_comb hU hQ0 hQ1 ha0 ha1 y n
    simp only [hahnExtonSum, Finset.sum_range_succ _ (n + 1)] at ih ⊢
    linear_combination ih + hc

/-- **The Hahn–Exton `q`-difference equation on cuts:** the finite-stage combination gets below
every positive tolerance. -/
theorem hahnExtonSum_qdiff_agree [Archimedean K] {Q a : K} (hU : ∀ x : K, 0 < x → IsUnit x)
    (hQ0 : 0 < Q) (hQ1 : Q < 1) (ha0 : 0 ≤ a) (ha1 : a < 1) (y : K) {ε : K} (hε : 0 < ε) :
    ∃ M, ∀ n, M ≤ n →
      |a * hahnExtonSum Q a (Q ^ 2 * y) n - (Q + a) * hahnExtonSum Q a (Q * y) n +
        Q * hahnExtonSum Q a y n + Q ^ 2 * y * hahnExtonSum Q a (Q * y) n| ≤ ε := by
  obtain ⟨N, hN⟩ := hTerm_halves hU hQ0 hQ1 ha0 ha1 y
  have hw1 : 0 < |y| + 1 := by positivity
  have hu := hU _ hw1
  have ei := Ring.mul_inverse_cancel _ hu
  have hi := QOU.Core.RingInverse.inverse_pos_of_pos hw1 hu
  obtain ⟨M, -, hM⟩ := abs_small_of_halves hN (mul_pos hε hi)
  refine ⟨M + 1, fun n hn => ?_⟩
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  rw [hahnExtonSum_stage_qdiff hU hQ0 hQ1 ha0 ha1 y m]
  have hQm : Q ^ m ≤ 1 := pow_le_one₀ hQ0.le hQ1.le
  have hQ2 : Q ^ 2 ≤ 1 := pow_le_one₀ hQ0.le hQ1.le
  have hscale : hTerm Q a (Q * y) m = Q ^ m * hTerm Q a y m := by
    unfold hTerm; rw [mul_pow]; ring
  have hsmall := hM m (by omega)
  have hA := abs_nonneg (hTerm Q a y m)
  have hy := abs_nonneg y
  rw [hscale, show Q ^ 2 * y * (Q ^ m * hTerm Q a y m) = (Q ^ 2 * Q ^ m) * (y * hTerm Q a y m)
    by ring, abs_mul (Q ^ 2 * Q ^ m), abs_of_nonneg (by positivity : (0 : K) ≤ Q ^ 2 * Q ^ m),
    abs_mul y]
  have hq : Q ^ 2 * Q ^ m ≤ 1 := by nlinarith [pow_pos hQ0 m, pow_pos hQ0 2]
  calc Q ^ 2 * Q ^ m * (|y| * |hTerm Q a y m|) ≤ 1 * (|y| * |hTerm Q a y m|) :=
        mul_le_mul_of_nonneg_right hq (by positivity)
    _ ≤ (|y| + 1) * (ε * Ring.inverse (|y| + 1)) := by
        rw [one_mul]; exact mul_le_mul (by linarith) hsmall hA hw1.le
    _ = ε := by linear_combination ε * ei

end QOU.Core.QHankelSeriesCut
