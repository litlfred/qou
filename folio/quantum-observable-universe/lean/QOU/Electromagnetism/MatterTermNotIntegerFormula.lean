import MathlibExt.QStepBasic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# A term from matter alone is not `q · [a] · [b]`

A photon term that comes only from closed charged lines is a sum of weights `w n` with
`w n · [n] ^ 2 = n`, one for each number `n` of turns. Each weight falls when `q > 1` grows, while
`q · [a] · [b]` rises. So no factor `C ≥ 0` and no added constant `K` make the two equal at two
values of `q`. The statement is for the first `N` turns, in any linearly ordered commutative ring.
No measured value appears.

* `pow_add_pow_mono`: `q ^ m + q ^ (-m)` does not fall.
* `qInt_mono`: `[n]` does not fall.
* `weight_anti`, `sum_anti`: the weights and their sum do not rise.
* `not_integer_formula`: the two functions differ, whatever `C ≥ 0` and `K`.
* `state_anti`, `states_not_integer_formula`: the same for a finite set of charged states, where a
  state of charge `c` and twist `t = r ^ (2 m)` has the weight `c ^ 2 / (r ^ m - r ^ (-m)) ^ 2`.
-/

namespace QOU.Electromagnetism.MatterTermNotIntegerFormula

open QStep (qIntSym)

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {q p q' p' : R}

theorem pow_add_pow_mono (hp : 0 ≤ p) (hp' : 0 ≤ p') (hq : 1 ≤ q) (hqq : q ≤ q')
    (h : q * p = 1) (h' : q' * p' = 1) (m : ℕ) : q ^ m + p ^ m ≤ q' ^ m + p' ^ m := by
  have p1 : p ≤ 1 := by nlinarith
  have p1' : p' ≤ 1 := by nlinarith
  have e : q ^ m * p ^ m = 1 := by rw [← mul_pow, h, one_pow]
  have e' : q' ^ m * p' ^ m = 1 := by rw [← mul_pow, h', one_pow]
  have a : q ^ m ≤ q' ^ m := pow_le_pow_left₀ (by linarith) hqq m
  have b : p ^ m * p' ^ m ≤ 1 := by
    have u := pow_le_one₀ (n := m) hp p1
    have v := pow_le_one₀ (n := m) hp' p1'
    nlinarith [pow_nonneg hp m, pow_nonneg hp' m, mul_nonneg (pow_nonneg hp m) (sub_nonneg.2 v)]
  have c : 0 ≤ (q' ^ m - q ^ m) * (1 - p ^ m * p' ^ m) := mul_nonneg (by linarith) (by linarith)
  have d : (q' ^ m - q ^ m) * (1 - p ^ m * p' ^ m) = (q' ^ m + p' ^ m) - (q ^ m + p ^ m) := by
    linear_combination p' ^ m * e - p ^ m * e'
  linarith

/-- `[n + 2] = q ^ (n + 1) + q ^ (-(n + 1)) + [n]`. -/
theorem qInt_step (h : q * p = 1) (n : ℕ) :
    qIntSym q p (n + 2) = q ^ (n + 1) + p ^ (n + 1) + qIntSym q p n := by
  simp only [qIntSym]
  rw [Finset.sum_range_succ, Finset.sum_range_succ']
  have : ∀ i ∈ Finset.range n, q ^ (i + 1) * p ^ (n + 2 - 1 - (i + 1)) = q ^ i * p ^ (n - 1 - i) := by
    intro i hi
    have hi := Finset.mem_range.1 hi
    have : n + 2 - 1 - (i + 1) = (n - 1 - i) + 1 := by omega
    rw [this, pow_succ, pow_succ]
    linear_combination q ^ i * p ^ (n - 1 - i) * h
  rw [Finset.sum_congr rfl this]
  simp
  ring

theorem qInt_mono (hp : 0 ≤ p) (hp' : 0 ≤ p') (hq : 1 ≤ q) (hqq : q ≤ q')
    (h : q * p = 1) (h' : q' * p' = 1) : ∀ n : ℕ, qIntSym q p n ≤ qIntSym q' p' n
  | 0 => by simp [qIntSym]
  | 1 => by simp [qIntSym]
  | n + 2 => by
    rw [qInt_step h, qInt_step h']
    linarith [qInt_mono hp hp' hq hqq h h' n, pow_add_pow_mono hp hp' hq hqq h h' (n + 1)]

theorem qInt_pos (hp : 0 ≤ p) (hq : 1 ≤ q) (h : q * p = 1) : ∀ n : ℕ, 0 < n → 0 < qIntSym q p n
  | 0, hn => absurd hn (lt_irrefl 0)
  | 1, _ => by simp [qIntSym]
  | n + 2, _ => by
    have hn : 0 ≤ qIntSym q p n := by
      rcases Nat.eq_zero_or_pos n with rfl | hn
      · simp [qIntSym]
      · exact (qInt_pos hp hq h n hn).le
    have : 0 < q ^ (n + 1) := pow_pos (by linarith) _
    have : 0 ≤ p ^ (n + 1) := pow_nonneg hp _
    rw [qInt_step h]; linarith

/-- The weight of `n` turns does not rise. -/
theorem weight_anti (hp : 0 ≤ p) (hp' : 0 ≤ p') (hq : 1 ≤ q) (hqq : q ≤ q')
    (h : q * p = 1) (h' : q' * p' = 1) {n : ℕ} (hn : 0 < n) {w w' : R}
    (hw : w * qIntSym q p n ^ 2 = n) (hw' : w' * qIntSym q' p' n ^ 2 = n) : w' ≤ w := by
  have a := qInt_pos hp hq h n hn
  have b := qInt_mono hp hp' hq hqq h h' n
  have nn : (0 : R) < n := Nat.cast_pos.2 hn
  have w0 : 0 < w' := by
    by_contra hc
    nlinarith [mul_nonneg (neg_nonneg.2 (not_lt.1 hc)) (sq_nonneg (qIntSym q' p' n))]
  have sq : qIntSym q p n ^ 2 ≤ qIntSym q' p' n ^ 2 := pow_le_pow_left₀ a.le b 2
  have : w' * qIntSym q p n ^ 2 ≤ w * qIntSym q p n ^ 2 := by
    rw [hw, ← hw']; exact mul_le_mul_of_nonneg_left sq w0.le
  exact le_of_mul_le_mul_right this (pow_pos a 2)

/-- The sum over `1, …, N` turns does not rise. -/
theorem sum_anti (hp : 0 ≤ p) (hp' : 0 ≤ p') (hq : 1 ≤ q) (hqq : q ≤ q')
    (h : q * p = 1) (h' : q' * p' = 1) (N : ℕ) {w w' : ℕ → R}
    (hw : ∀ n, w n * qIntSym q p (n + 1) ^ 2 = (n + 1 : ℕ))
    (hw' : ∀ n, w' n * qIntSym q' p' (n + 1) ^ 2 = (n + 1 : ℕ)) :
    ∑ n ∈ Finset.range N, w' n ≤ ∑ n ∈ Finset.range N, w n :=
  Finset.sum_le_sum fun n _ => weight_anti hp hp' hq hqq h h' n.succ_pos (hw n) (hw' n)

/-- **Not the integer formula.** Let `s`, `s'` be the values of any quantity that does not rise from
`q` to `q' > q`, for instance the sum of `sum_anti`. Then `C · s + K` is not `q · [a] · [b]` at both. -/
theorem not_integer_formula (hp : 0 ≤ p) (hp' : 0 ≤ p') (hq : 1 ≤ q) (hqq : q < q')
    (h : q * p = 1) (h' : q' * p' = 1) {a b : ℕ} (ha : 0 < a) (hb : 0 < b) {s s' C K : R}
    (hs : s' ≤ s) (hC : 0 ≤ C) :
    ¬ (C * s + K = q * qIntSym q p a * qIntSym q p b ∧
      C * s' + K = q' * qIntSym q' p' a * qIntSym q' p' b) := by
  rintro ⟨e, e'⟩
  have a0 := qInt_pos hp hq h a ha
  have b0 := qInt_pos hp hq h b hb
  have am := qInt_mono hp hp' hq hqq.le h h' a
  have bm := qInt_mono hp hp' hq hqq.le h h' b
  have q0 : 0 < q' := by linarith
  have k1 : q * qIntSym q p a < q' * qIntSym q' p' a :=
    mul_lt_mul hqq am a0 q0.le
  have k2 : q * qIntSym q p a * qIntSym q p b < q' * qIntSym q' p' a * qIntSym q' p' b :=
    mul_lt_mul k1 bm b0 (mul_pos q0 (a0.trans_le am)).le
  have := mul_le_mul_of_nonneg_left hs hC
  linarith

/-- One charged state: a weight `w` with `w · (r ^ m - r ^ (-m)) ^ 2 = c ^ 2` does not rise with `r > 1`. -/
theorem state_anti {r s r' s' : R} (hs : 0 ≤ s) (hs' : 0 ≤ s') (hr : 1 < r) (hrr : r ≤ r')
    (h : r * s = 1) (h' : r' * s' = 1) {m : ℕ} (hm : 0 < m) {w w' c : R}
    (hw : w * (r ^ m - s ^ m) ^ 2 = c ^ 2) (hw' : w' * (r' ^ m - s' ^ m) ^ 2 = c ^ 2) : w' ≤ w := by
  have r0 : 0 < r := by linarith
  have s1 : s ≤ 1 := by nlinarith
  have ss : s' ≤ s := by
    have : s' * r ≤ s * r := by nlinarith
    exact le_of_mul_le_mul_right this r0
  have a : r ^ m ≤ r' ^ m := pow_le_pow_left₀ r0.le hrr m
  have b : s' ^ m ≤ s ^ m := pow_le_pow_left₀ hs' ss m
  have d : 0 < r ^ m - s ^ m := by
    have := one_lt_pow₀ hr hm.ne'
    have := pow_le_one₀ (n := m) hs s1
    linarith
  have sq : (r ^ m - s ^ m) ^ 2 ≤ (r' ^ m - s' ^ m) ^ 2 := pow_le_pow_left₀ d.le (by linarith) 2
  have d' : 0 < (r' ^ m - s' ^ m) ^ 2 := pow_pos (by linarith) 2
  have w0 : 0 ≤ w' := nonneg_of_mul_nonneg_left (by rw [hw']; positivity) d'
  have : w' * (r ^ m - s ^ m) ^ 2 ≤ w * (r ^ m - s ^ m) ^ 2 := by
    rw [hw, ← hw']; exact mul_le_mul_of_nonneg_left sq w0
  exact le_of_mul_le_mul_right this (pow_pos d 2)

/-- **A finite set of charged states** whose twists are fixed positive powers of a root `r` of
`q = r ^ k` does not give `q · [a] · [b]`, whatever the factor `C ≥ 0` and the constant `K`. -/
theorem states_not_integer_formula {ι : Type*} (S : Finset ι) (c : ι → R) (m : ι → ℕ)
    (hm : ∀ i ∈ S, 0 < m i) {r s r' s' : R} (hs : 0 ≤ s) (hs' : 0 ≤ s') (hr : 1 < r)
    (hrr : r < r') (h : r * s = 1) (h' : r' * s' = 1) {k : ℕ} (hk : 0 < k) {w w' : ι → R}
    (hw : ∀ i ∈ S, w i * (r ^ m i - s ^ m i) ^ 2 = c i ^ 2)
    (hw' : ∀ i ∈ S, w' i * (r' ^ m i - s' ^ m i) ^ 2 = c i ^ 2)
    {a b : ℕ} (ha : 0 < a) (hb : 0 < b) {C K : R} (hC : 0 ≤ C) :
    ¬ (C * ∑ i ∈ S, w i + K = r ^ k * qIntSym (r ^ k) (s ^ k) a * qIntSym (r ^ k) (s ^ k) b ∧
      C * ∑ i ∈ S, w' i + K =
        r' ^ k * qIntSym (r' ^ k) (s' ^ k) a * qIntSym (r' ^ k) (s' ^ k) b) :=
  not_integer_formula (pow_nonneg hs k) (pow_nonneg hs' k) (one_le_pow₀ hr.le)
    (pow_lt_pow_left₀ hrr (by linarith) hk.ne') (by rw [← mul_pow, h, one_pow])
    (by rw [← mul_pow, h', one_pow]) ha hb
    (Finset.sum_le_sum fun i hi => state_anti hs hs' hr hrr.le h h' (hm i hi) (hw i hi) (hw' i hi)) hC

end QOU.Electromagnetism.MatterTermNotIntegerFormula
