/-
Copyright (c) 2026 litlfred. Released under CC BY 4.0.
-/
import QOU.Core.QHankelPochhammer

/-!
# Euler's `q`-exponential on cuts, over an ordered commutative ring (QHankel cut chain, stage 1)

Stage 1 of the cut-form rewrite of `QOU.Transcendental.Nuclear.QHankelOrthogonalityAndInversionReal`
(owner card 2026-12-11, "Cut forms, chain by chain"). Everything here is stated over an
ordered commutative ring `K` in which every positive element is a unit (`hU`), with `1/x` read as
`Ring.inverse x`, and, where an index must be found, `[Archimedean K]`. No series, no `tsum`,
no real number: the limit is carried by explicit rates on the partial sums
`E_n(w) = Σ_{k<n} (−1)^k Q^{k(k−1)/2} w^k / (Q; Q)_k`.

* `qExpEulerTerm_succ`: `(1 − Q^{k+1})·e_{k+1}(w) = −Q^k w · e_k(w)`, the term recursion.
* `abs_qExpEulerTerm_succ_le`: `Q^k |w| ≤ ρ(1 − Q)` gives `|e_{k+1}| ≤ ρ |e_k|`.
* `exists_halving_index`: some `N` has `2 Q^N |w| ≤ 1 − Q`, so the terms halve from `N` on
  (`two_mul_abs_succ_le`). The Gaussian factor makes this hold at every `w`.
* `sum_Ico_abs_le_two_mul`: past the halving index the tail is at most twice its first term.
* `abs_qExpEulerTerm_small`: the terms get below every positive tolerance.
* `qExpEulerSum_cauchy`: the partial sums are Cauchy, with that rate.
* `qExpEulerSum_qdiff_agree`: the partial sums at `w` and `(1 − w)` times those at `Q w` get
  arbitrarily close: Euler's `q`-difference equation on cuts.

The real file reads these at `K = ℝ`. No `sorry`, no axiom, no empirical input.
-/

noncomputable section

namespace QOU.Core.QHankelEulerCut

open Finset QOU.Transcendental.Nuclear.QHankelReal

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The partial sums `E_n(w)` of Euler's `q`-exponential series. -/
def qExpEulerSum (Q w : K) (n : ℕ) : K := ∑ k ∈ range n, qExpEulerTerm Q w k

theorem qPoch_pos {Q : K} (hQ0 : 0 < Q) (hQ1 : Q < 1) (n : ℕ) : 0 < qPoch Q Q n :=
  (qPoch_self_bounds hQ0 hQ1 n).2.1

theorem one_sub_pow_succ_pos {Q : K} (hQ0 : 0 < Q) (hQ1 : Q < 1) (k : ℕ) :
    0 < 1 - Q ^ (k + 1) := by
  have : Q ^ (k + 1) < 1 := pow_lt_one₀ hQ0.le hQ1 (Nat.succ_ne_zero k)
  linarith

/-- **The term recursion** `(1 − Q^{k+1})·e_{k+1}(w) = −Q^k w · e_k(w)`. -/
theorem qExpEulerTerm_succ {Q : K} (hU : ∀ x : K, 0 < x → IsUnit x) (hQ0 : 0 < Q) (hQ1 : Q < 1)
    (w : K) (k : ℕ) :
    (1 - Q ^ (k + 1)) * qExpEulerTerm Q w (k + 1) = -(Q ^ k * w) * qExpEulerTerm Q w k := by
  have hP := hU _ (qPoch_pos hQ0 hQ1 k)
  have hF := hU _ (one_sub_pow_succ_pos hQ0 hQ1 k)
  have eP := Ring.mul_inverse_cancel _ hP
  have eF := Ring.mul_inverse_cancel _ hF
  unfold qExpEulerTerm
  rw [qPoch_succ, show Q * Q ^ k = Q ^ (k + 1) by ring, Ring.mul_inverse_rev,
    Nat.add_sub_cancel, tri_succ_eq]
  linear_combination
    (-1 : K) ^ (k + 1) * Q ^ (k * (k - 1) / 2) * Q ^ k * w ^ (k + 1) * Ring.inverse (qPoch Q Q k) * eF

/-- `|e_k(w)|`, the absolute Euler terms. -/
def eAbs (Q w : K) (k : ℕ) : K := |qExpEulerTerm Q w k|

theorem eAbs_nonneg (Q w : K) (k : ℕ) : 0 ≤ eAbs Q w k := abs_nonneg _

/-- **Ratio bound.** If `Q^k |w| ≤ ρ (1 − Q)` then `|e_{k+1}| ≤ ρ |e_k|`. -/
theorem abs_qExpEulerTerm_succ_le {Q : K} (hU : ∀ x : K, 0 < x → IsUnit x) (hQ0 : 0 < Q)
    (hQ1 : Q < 1) (w : K) {ρ : K} (hρ : 0 ≤ ρ) {k : ℕ} (hk : Q ^ k * |w| ≤ ρ * (1 - Q)) :
    eAbs Q w (k + 1) ≤ ρ * eAbs Q w k := by
  have hf : 1 - Q ≤ 1 - Q ^ (k + 1) := by
    have : Q ^ (k + 1) ≤ Q := pow_le_of_le_one hQ0.le hQ1.le (Nat.succ_ne_zero k)
    linarith
  have hfp := one_sub_pow_succ_pos hQ0 hQ1 k
  have key : (1 - Q ^ (k + 1)) * eAbs Q w (k + 1) = Q ^ k * |w| * eAbs Q w k := by
    unfold eAbs
    rw [← abs_of_pos hfp, ← abs_mul, qExpEulerTerm_succ hU hQ0 hQ1 w k, abs_mul, abs_neg,
      abs_mul, abs_of_pos (pow_pos hQ0 k)]
  have ha := eAbs_nonneg Q w k
  refine le_of_mul_le_mul_left ?_ hfp
  rw [key]
  calc Q ^ k * |w| * eAbs Q w k ≤ ρ * (1 - Q) * eAbs Q w k :=
        mul_le_mul_of_nonneg_right hk ha
    _ ≤ ρ * (1 - Q ^ (k + 1)) * eAbs Q w k := by
        apply mul_le_mul_of_nonneg_right _ ha
        exact mul_le_mul_of_nonneg_left hf hρ
    _ = (1 - Q ^ (k + 1)) * (ρ * eAbs Q w k) := by ring

/-- Bernoulli in product form: `(1 + N d)(1 − d)^N ≤ 1` for `0 ≤ d ≤ 1`. -/
theorem one_add_mul_mul_pow_le {d : K} (hd0 : 0 ≤ d) (hd1 : d ≤ 1) (N : ℕ) :
    (1 + N * d) * (1 - d) ^ N ≤ 1 := by
  have hb : 1 + N * d ≤ (1 + d) ^ N := one_add_mul_le_pow (by linarith) N
  have hp : 0 ≤ (1 - d) ^ N := pow_nonneg (by linarith) N
  have hq : (1 + d) ^ N * (1 - d) ^ N ≤ 1 := by
    rw [← mul_pow]
    exact pow_le_one₀ (by nlinarith) (by nlinarith)
  nlinarith

/-- **A halving index exists at every `w`:** some `N` has `2 Q^N |w| ≤ 1 − Q`. -/
theorem exists_halving_index [Archimedean K] {Q : K} (hQ0 : 0 < Q) (hQ1 : Q < 1) (w : K) :
    ∃ N : ℕ, 2 * (Q ^ N * |w|) ≤ 1 - Q := by
  set d := 1 - Q with hd
  have hd0 : 0 < d := by rw [hd]; linarith
  obtain ⟨N, hN⟩ := Archimedean.arch (2 * |w|) (mul_pos hd0 hd0)
  refine ⟨N, ?_⟩
  have hB := one_add_mul_mul_pow_le hd0.le (by rw [hd]; linarith) N
  rw [show 1 - d = Q by rw [hd]; ring] at hB
  have hQN := (pow_pos hQ0 N).le
  have hN' : 2 * |w| ≤ N * (d * d) := by simpa [nsmul_eq_mul] using hN
  have h1 : Q ^ N * (N * d) ≤ 1 := by nlinarith
  calc 2 * (Q ^ N * |w|) = Q ^ N * (2 * |w|) := by ring
    _ ≤ Q ^ N * (N * (d * d)) := mul_le_mul_of_nonneg_left hN' hQN
    _ = d * (Q ^ N * (N * d)) := by ring
    _ ≤ d * 1 := mul_le_mul_of_nonneg_left h1 hd0.le
    _ = 1 - Q := by rw [mul_one, hd]

/-- Past a halving index the terms halve: `2 |e_{k+1}| ≤ |e_k|`. -/
theorem two_mul_abs_succ_le {Q : K} (hU : ∀ x : K, 0 < x → IsUnit x) (hQ0 : 0 < Q)
    (hQ1 : Q < 1) {w : K} {N : ℕ} (hN : 2 * (Q ^ N * |w|) ≤ 1 - Q) {k : ℕ} (hk : N ≤ k) :
    2 * eAbs Q w (k + 1) ≤ eAbs Q w k := by
  have h2 : IsUnit (2 : K) := hU 2 two_pos
  have e2 := Ring.mul_inverse_cancel (2 : K) h2
  have hi2 : 0 < Ring.inverse (2 : K) := QOU.Core.RingInverse.inverse_pos_of_pos two_pos h2
  have hQk : Q ^ k ≤ Q ^ N := pow_le_pow_of_le_one hQ0.le hQ1.le hk
  have hk' : Q ^ k * |w| ≤ Ring.inverse 2 * (1 - Q) := by
    have : 2 * (Q ^ k * |w|) ≤ 1 - Q := by nlinarith [abs_nonneg w]
    nlinarith
  have := abs_qExpEulerTerm_succ_le hU hQ0 hQ1 w hi2.le hk'
  nlinarith [eAbs_nonneg Q w k]

/-- **Tail bound.** Past a halving index, `Σ_{k ∈ [n, m)} |e_k| ≤ 2 |e_n|`. -/
theorem sum_Ico_abs_le_two_mul {Q : K} (hU : ∀ x : K, 0 < x → IsUnit x) (hQ0 : 0 < Q)
    (hQ1 : Q < 1) {w : K} {N : ℕ} (hN : 2 * (Q ^ N * |w|) ≤ 1 - Q) {n : ℕ} (hn : N ≤ n)
    (m : ℕ) : ∑ k ∈ Ico n m, eAbs Q w k ≤ 2 * eAbs Q w n - 2 * eAbs Q w (max n m) := by
  induction m with
  | zero => simp [Nat.max_zero]
  | succ m ih =>
    rcases le_or_lt (m + 1) n with h | h
    · rw [Finset.Ico_eq_empty_of_le h, Finset.sum_empty, max_eq_left h]; ring_nf; rfl
    · have hnm : n ≤ m := by omega
      rw [Finset.sum_Ico_succ_top hnm, max_eq_right h.le]
      rw [max_eq_right hnm] at ih
      have := two_mul_abs_succ_le hU hQ0 hQ1 hN (hn.trans hnm)
      linarith

theorem sum_Ico_abs_le {Q : K} (hU : ∀ x : K, 0 < x → IsUnit x) (hQ0 : 0 < Q)
    (hQ1 : Q < 1) {w : K} {N : ℕ} (hN : 2 * (Q ^ N * |w|) ≤ 1 - Q) {n : ℕ} (hn : N ≤ n)
    (m : ℕ) : ∑ k ∈ Ico n m, eAbs Q w k ≤ 2 * eAbs Q w n := by
  have := sum_Ico_abs_le_two_mul hU hQ0 hQ1 hN hn m
  have := eAbs_nonneg Q w (max n m)
  linarith

/-- Geometric decay past the halving index: `2^d |e_{N+d}| ≤ |e_N|`. -/
theorem two_pow_mul_abs_le {Q : K} (hU : ∀ x : K, 0 < x → IsUnit x) (hQ0 : 0 < Q)
    (hQ1 : Q < 1) {w : K} {N : ℕ} (hN : 2 * (Q ^ N * |w|) ≤ 1 - Q) (d : ℕ) :
    2 ^ d * eAbs Q w (N + d) ≤ eAbs Q w N := by
  induction d with
  | zero => simp
  | succ d ih =>
    have := two_mul_abs_succ_le hU hQ0 hQ1 hN (k := N + d) (Nat.le_add_right N d)
    rw [← add_assoc, pow_succ]
    nlinarith [pow_pos (two_pos : (0 : K) < 2) d]

/-- **The terms get below every positive tolerance.** -/
theorem abs_qExpEulerTerm_small [Archimedean K] {Q : K} (hU : ∀ x : K, 0 < x → IsUnit x)
    (hQ0 : 0 < Q) (hQ1 : Q < 1) {w : K} {N : ℕ} (hN : 2 * (Q ^ N * |w|) ≤ 1 - Q) {ε : K}
    (hε : 0 < ε) : ∃ M, N ≤ M ∧ ∀ n, M ≤ n → eAbs Q w n ≤ ε := by
  obtain ⟨d, hd⟩ := Archimedean.arch (eAbs Q w N) hε
  have hd' : eAbs Q w N ≤ d * ε := by simpa [nsmul_eq_mul] using hd
  refine ⟨N + d, Nat.le_add_right N d, fun n hn => ?_⟩
  obtain ⟨e, rfl⟩ : ∃ e, n = N + (d + e) := ⟨n - N - d, by omega⟩
  have hg := two_pow_mul_abs_le hU hQ0 hQ1 hN (d + e)
  have hpow : (d : K) ≤ 2 ^ (d + e) := by
    have h1 : (d : K) < 2 ^ d := by exact_mod_cast Nat.lt_two_pow_self
    have h2 : (2 : K) ^ d ≤ 2 ^ (d + e) := pow_le_pow_right₀ (by norm_num) (Nat.le_add_right d e)
    linarith
  have hA := eAbs_nonneg Q w (N + (d + e))
  by_contra hc
  push_neg at hc
  have : (d : K) * ε < 2 ^ (d + e) * eAbs Q w (N + (d + e)) := by
    calc (d : K) * ε ≤ 2 ^ (d + e) * ε := mul_le_mul_of_nonneg_right hpow hε.le
      _ < 2 ^ (d + e) * eAbs Q w (N + (d + e)) :=
          mul_lt_mul_of_pos_left hc (pow_pos two_pos _)
  linarith

/-- **The partial sums are Cauchy** at every `w`, with an explicit rate. -/
theorem qExpEulerSum_cauchy [Archimedean K] {Q : K} (hU : ∀ x : K, 0 < x → IsUnit x)
    (hQ0 : 0 < Q) (hQ1 : Q < 1) (w : K) {ε : K} (hε : 0 < ε) :
    ∃ M, ∀ n m, M ≤ n → n ≤ m → |qExpEulerSum Q w m - qExpEulerSum Q w n| ≤ ε := by
  obtain ⟨N, hN⟩ := exists_halving_index hQ0 hQ1 w
  have h2 : (0 : K) < 2 := two_pos
  obtain ⟨M, hNM, hM⟩ := abs_qExpEulerTerm_small hU hQ0 hQ1 hN (ε := ε * Ring.inverse 2)
    (mul_pos hε (QOU.Core.RingInverse.inverse_pos_of_pos h2 (hU 2 h2)))
  refine ⟨M, fun n m hn hnm => ?_⟩
  have e2 := Ring.mul_inverse_cancel (2 : K) (hU 2 h2)
  unfold qExpEulerSum
  rw [← Finset.sum_range_add_sum_Ico _ hnm, add_sub_cancel_left]
  calc |∑ k ∈ Ico n m, qExpEulerTerm Q w k| ≤ ∑ k ∈ Ico n m, eAbs Q w k :=
        Finset.abs_sum_le_sum_abs _ _
    _ ≤ 2 * eAbs Q w n := sum_Ico_abs_le hU hQ0 hQ1 hN (hNM.trans hn) m
    _ ≤ 2 * (ε * Ring.inverse 2) := by
        have := hM n hn; nlinarith
    _ = ε := by linear_combination ε * e2

/-- The stage identity behind the `q`-difference equation:
`E_{n+1}(w) − (1 − w) E_{n+1}(Q w) = w · e_n(Q w)`. -/
theorem qExpEulerSum_stage_fe {Q : K} (hU : ∀ x : K, 0 < x → IsUnit x) (hQ0 : 0 < Q)
    (hQ1 : Q < 1) (w : K) (n : ℕ) :
    qExpEulerSum Q w (n + 1) - (1 - w) * qExpEulerSum Q (Q * w) (n + 1) =
      w * qExpEulerTerm Q (Q * w) n := by
  induction n with
  | zero =>
    simp [qExpEulerSum]
  | succ n ih =>
    have hP := hU _ (qPoch_pos hQ0 hQ1 (n + 1))
    have hF := hU _ (one_sub_pow_succ_pos hQ0 hQ1 n)
    have hrec := qExpEulerTerm_succ hU hQ0 hQ1 w n
    have hrec' := qExpEulerTerm_succ hU hQ0 hQ1 (Q * w) n
    have hscale : qExpEulerTerm Q (Q * w) (n + 1) = Q ^ (n + 1) * qExpEulerTerm Q w (n + 1) := by
      unfold qExpEulerTerm; rw [mul_pow]; ring
    have hscale0 : qExpEulerTerm Q (Q * w) n = Q ^ n * qExpEulerTerm Q w n := by
      unfold qExpEulerTerm; rw [mul_pow]; ring
    have hs1 : qExpEulerSum Q w (n + 1 + 1) = qExpEulerSum Q w (n + 1) + qExpEulerTerm Q w (n + 1) :=
      Finset.sum_range_succ _ _
    have hs2 : qExpEulerSum Q (Q * w) (n + 1 + 1) =
        qExpEulerSum Q (Q * w) (n + 1) + qExpEulerTerm Q (Q * w) (n + 1) :=
      Finset.sum_range_succ _ _
    rw [hs1, hs2]
    rw [hscale] at hrec' ⊢
    rw [hscale0] at ih hrec'
    linear_combination ih + hrec

/-- **Euler's `q`-difference equation on cuts:** the partial sums at `w` and `(1 − w)` times
those at `Q w` get within every positive tolerance of each other. -/
theorem qExpEulerSum_qdiff_agree [Archimedean K] {Q : K} (hU : ∀ x : K, 0 < x → IsUnit x)
    (hQ0 : 0 < Q) (hQ1 : Q < 1) (w : K) {ε : K} (hε : 0 < ε) :
    ∃ M, ∀ n, M ≤ n →
      |qExpEulerSum Q w n - (1 - w) * qExpEulerSum Q (Q * w) n| ≤ ε := by
  obtain ⟨N, hN⟩ := exists_halving_index hQ0 hQ1 w
  have hw1 : 0 < |w| + 1 := by positivity
  have hu := hU _ hw1
  have ei := Ring.mul_inverse_cancel _ hu
  have hi := QOU.Core.RingInverse.inverse_pos_of_pos hw1 hu
  obtain ⟨M, -, hM⟩ := abs_qExpEulerTerm_small hU hQ0 hQ1 hN (mul_pos hε hi)
  refine ⟨M + 1, fun n hn => ?_⟩
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  rw [qExpEulerSum_stage_fe hU hQ0 hQ1 w m, abs_mul]
  have hterm : |qExpEulerTerm Q (Q * w) m| ≤ eAbs Q w m := by
    unfold eAbs qExpEulerTerm
    rw [mul_pow]
    have hqm : Q ^ m ≤ 1 := pow_le_one₀ hQ0.le hQ1.le
    have hqm0 : 0 ≤ Q ^ m := pow_nonneg hQ0.le m
    rw [show (-1 : K) ^ m * Q ^ (m * (m - 1) / 2) * (Q ^ m * w ^ m) * Ring.inverse (qPoch Q Q m)
        = Q ^ m * ((-1 : K) ^ m * Q ^ (m * (m - 1) / 2) * w ^ m * Ring.inverse (qPoch Q Q m))
        by ring, abs_mul, abs_of_nonneg hqm0]
    exact mul_le_of_le_one_left (abs_nonneg _) hqm
  have hsmall := hM m (by omega)
  have hA := eAbs_nonneg Q w m
  calc |w| * |qExpEulerTerm Q (Q * w) m| ≤ |w| * eAbs Q w m :=
        mul_le_mul_of_nonneg_left hterm (abs_nonneg w)
    _ ≤ (|w| + 1) * (ε * Ring.inverse (|w| + 1)) := by
        apply mul_le_mul (by linarith) hsmall hA hw1.le
    _ = ε := by linear_combination ε * ei

end QOU.Core.QHankelEulerCut
