import BraidKnotOctonion.QSchurWeightIdempotent
import BraidKnotOctonion.QuantumSl2QArith

/-!
# Alternating sums of balanced `q`-binomials

For the balanced binomial `[c, t]` of `QSchurWeightIdempotent.qbin`, over a commutative ring with
`q * qi = 1`:

* `qbin_absorb`, `qbin_succ_absorb`: `[t+1][c, t+1] = [c−t][c, t]` and `[t+1][c+1, t+1] = [c+1][c, t]`;
* `qbin_succ'`: the second `q`-Pascal rule; `qbin_symm`: `[m+n, m] = [m+n, n]`;
* `sum_qbin`: `Σ_c (−q^{1−a})^c [j+a, c] [p+c, j]` is `(−q^{p+1})^j` for `a = 0`, and `0` for `a > 0`.

The last sum is a `q`-difference of order `j + a` of a polynomial of degree `j` in `q^{2c}`. It gives
the quantum Weyl element of `U_q(sl₂)` on a simple module.
-/

namespace QOU.Mass.QuantumSl2

open QOU.SchurWeyl.QSchurWeightIdempotent Finset

variable {R : Type*} [CommRing R] {q qi : R}

/-- `[m+n] = q^n [m] + qi^m [n]`. -/
lemma qintOf_add (m n : ℕ) :
    qintOf q qi (m + n) = q ^ n * qintOf q qi m + qi ^ m * qintOf q qi n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [← add_assoc, qintOf_succ', qintOf_succ' q qi n, ih]
    ring

/-- `(q − qi)([a][m+c] − [a+m][c]) = [m](q^a qi^c − qi^a q^c)`. -/
lemma qintOf_exchange (a c m : ℕ) : (q - qi) * (qintOf q qi a * qintOf q qi (c + m) -
    qintOf q qi (a + m) * qintOf q qi c) = qintOf q qi m * (q ^ a * qi ^ c - qi ^ a * q ^ c) := by
  have h1 := qintOf_mul_sub q qi (c + m)
  have h2 := qintOf_mul_sub q qi c
  have h3 := qintOf_mul_sub q qi m
  have h4 := qintOf_mul_sub q qi a
  rw [qintOf_add a m]
  rw [pow_add, pow_add] at h1
  linear_combination qintOf q qi a * h1 - (q ^ m * qintOf q qi a + qi ^ a * qintOf q qi m) * h2 -
    qintOf q qi a * qi ^ c * h3 + qintOf q qi m * qi ^ c * h4

/-- `(q − qi)([b+m][c+m] − [b][c]) = [m](q^{b+c+m} − qi^{b+c+m})`. -/
lemma qintOf_mul_add (hq : q * qi = 1) (b c m : ℕ) :
    (q - qi) * (qintOf q qi (b + m) * qintOf q qi (c + m) - qintOf q qi b * qintOf q qi c) =
      qintOf q qi m * (q ^ (b + c + m) - qi ^ (b + c + m)) := by
  have h1 := qintOf_mul_sub q qi (c + m)
  have h2 := qintOf_mul_sub q qi b
  have h3 := qintOf_mul_sub q qi m
  have h4 := qintOf_mul_sub q qi c
  have hm : q ^ m * qi ^ m = 1 := by rw [← mul_pow, hq, one_pow]
  rw [qintOf_add b m]
  rw [pow_add, pow_add] at h1
  simp only [pow_add]
  linear_combination (q ^ m * qintOf q qi b + qi ^ b * qintOf q qi m) * h1 -
    qintOf q qi b * h4 - qintOf q qi b * q ^ c * q ^ m * h3 + qintOf q qi m * q ^ c * q ^ m * h2 +
    qintOf q qi b * (q ^ c - qi ^ c) * hm

/-- `[t+1] [c, t+1] = [c−t] [c, t]`. -/
lemma qbin_absorb (c t : ℕ) :
    qintOf q qi (t + 1) * qbin q qi c (t + 1) = qintOf q qi (c - t) * qbin q qi c t := by
  induction c generalizing t with
  | zero => simp [qbin]
  | succ c ih =>
    rcases lt_or_ge c t with h | h
    · rw [qbin_eq_zero_of_lt q qi (by omega : c + 1 < t + 1), show c + 1 - t = 0 by omega]; simp
    · have hs : qintOf q qi (t + 1) * qbin q qi (c + 1) (t + 1)
          = qintOf q qi (c + 1) * qbin q qi c t := by
        obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le h
        have h1 := ih t
        have h2 := qintOf_add (q := q) (qi := qi) m (t + 1)
        rw [Nat.add_sub_cancel_left] at h1
        rw [show t + m + 1 = m + (t + 1) by ring, h2, show m + (t + 1) = t + m + 1 by ring, qbin,
          Nat.add_sub_cancel_left]
        linear_combination q ^ (t + 1) * h1
      rw [hs]
      cases t with
      | zero => simp [qbin]
      | succ t =>
        obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le h
        have h1 := ih t
        rw [show t + 1 + m - t = m + 1 by omega] at h1
        have h2 := qintOf_add (q := q) (qi := qi) (m + 1) (t + 1)
        rw [show t + 1 + m + 1 - (t + 1) = m + 1 by omega, qbin,
          show t + 1 + m - t = m + 1 by omega, show t + 1 + m + 1 = m + 1 + (t + 1) by ring, h2]
        linear_combination qi ^ (m + 1) * h1

/-- `[t+1] [c+1, t+1] = [c+1] [c, t]`. -/
lemma qbin_succ_absorb (c t : ℕ) :
    qintOf q qi (t + 1) * qbin q qi (c + 1) (t + 1) = qintOf q qi (c + 1) * qbin q qi c t := by
  rcases lt_or_ge c t with h | h
  · rw [qbin_eq_zero_of_lt q qi (by omega : c + 1 < t + 1), qbin_eq_zero_of_lt q qi h]; simp
  · obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le h
    have h1 := qbin_absorb (q := q) (qi := qi) (t + m) t
    have h2 := qintOf_add (q := q) (qi := qi) m (t + 1)
    rw [Nat.add_sub_cancel_left] at h1
    rw [show t + m + 1 = m + (t + 1) by ring, h2, show m + (t + 1) = t + m + 1 by ring, qbin,
      Nat.add_sub_cancel_left]
    linear_combination q ^ (t + 1) * h1

/-- The second `q`-Pascal rule: `[c+1, t+1] = qi^{t+1} [c, t+1] + q^{c−t} [c, t]`. -/
lemma qbin_succ' (c t : ℕ) :
    qbin q qi (c + 1) (t + 1) = qi ^ (t + 1) * qbin q qi c (t + 1) + q ^ (c - t) * qbin q qi c t := by
  have h := qbin_absorb (q := q) (qi := qi) c t
  have h1 := qintOf_mul_sub q qi (t + 1)
  have h2 := qintOf_mul_sub q qi (c - t)
  rw [qbin]
  linear_combination (q - qi) * h - qbin q qi c (t + 1) * h1 + qbin q qi c t * h2

/-- `[m+n, m] = [m+n, n]`. -/
lemma qbin_symm (m n : ℕ) : qbin q qi (m + n) m = qbin q qi (m + n) n := by
  induction m generalizing n with
  | zero => rw [Nat.zero_add, qbin_self]; cases n <;> rfl
  | succ m ih =>
    induction n with
    | zero => rw [Nat.add_zero, qbin_self]; rfl
    | succ n ih' =>
      rw [show m + 1 + (n + 1) = m + 1 + n + 1 by ring, qbin, qbin_succ',
        show m + 1 + n - m = n + 1 by omega, show m + 1 + n - n = m + 1 by omega, ih',
        show m + 1 + n = m + (n + 1) by ring, ih (n + 1)]
      ring

/-- Summation by the second `q`-Pascal rule. -/
lemma sum_qbin_succ (r : ℕ) (f : ℕ → R) :
    ∑ c ∈ range (r + 2), f c * qbin q qi (r + 1) c =
      ∑ c ∈ range (r + 1), qbin q qi r c * (qi ^ c * f c + q ^ (r - c) * f (c + 1)) := by
  rw [sum_range_succ']
  simp only [qbin_succ', mul_add, sum_add_distrib]
  have h0 : ∑ c ∈ range (r + 1), f (c + 1) * (qi ^ (c + 1) * qbin q qi r (c + 1)) + f 0 =
      ∑ c ∈ range (r + 1), qbin q qi r c * (qi ^ c * f c) := by
    rw [sum_range_succ, qbin_eq_zero_of_lt q qi (Nat.lt_succ_self r), mul_zero, mul_zero, add_zero,
      sum_range_succ' _ r]
    congr 1
    · exact sum_congr rfl fun c _ => by ring
    · cases r <;> simp [qbin]
  have h1 : f 0 * qbin q qi (r + 1) 0 = f 0 := by rw [qbin, mul_one]
  rw [h1, ← h0, add_right_comm]
  congr 1
  exact sum_congr rfl fun c _ => by ring

/-- **The alternating sum.** -/
theorem sum_qbin (hq : q * qi = 1) (j a p : ℕ) :
    ∑ c ∈ range (j + a + 1), (-(q * qi ^ a)) ^ c * qbin q qi (p + c) j * qbin q qi (j + a) c =
      if a = 0 then (-q ^ (p + 1)) ^ j else 0 := by
  have hk : ∀ k : ℕ, q ^ k * qi ^ k = 1 := fun k => by rw [← mul_pow, hq, one_pow]
  induction j with
  | zero =>
    cases a with
    | zero => simp [qbin]
    | succ a =>
      rw [if_neg (Nat.succ_ne_zero a), show 0 + (a + 1) + 1 = a + 2 by ring,
        show 0 + (a + 1) = a + 1 by ring, sum_qbin_succ]
      refine sum_eq_zero fun c hc => ?_
      obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le (Nat.lt_succ_iff.1 (mem_range.1 hc))
      have e1 := hk m
      have e2 := hk c
      have h1 : ∀ c, qbin q qi (p + c) 0 = 1 := fun c => by cases p + c <;> rfl
      rw [h1, h1, Nat.add_sub_cancel_left, pow_succ (-(q * qi ^ (c + m + 1)))]
      have : q ^ m * (q * qi ^ (c + m + 1)) = qi ^ c := by
        linear_combination (qi ^ c * q ^ m * qi ^ m) * hq + qi ^ c * e1
      linear_combination -(qbin q qi (c + m) c * (-(q * qi ^ (c + m + 1))) ^ c) * this
  | succ j ih =>
    rw [show j + 1 + a + 1 = j + a + 2 by ring, show j + 1 + a = j + a + 1 by ring,
      sum_qbin_succ]
    have : ∀ c ∈ range (j + a + 1), qbin q qi (j + a) c *
        (qi ^ c * ((-(q * qi ^ a)) ^ c * qbin q qi (p + c) (j + 1)) +
          q ^ (j + a - c) * ((-(q * qi ^ a)) ^ (c + 1) * qbin q qi (p + (c + 1)) (j + 1))) =
        -q ^ (p + 1) * ((-(q * qi ^ a)) ^ c * qbin q qi (p + c) j * qbin q qi (j + a) c) := by
      intro c hc
      obtain ⟨m, hm⟩ := Nat.exists_eq_add_of_le (Nat.lt_succ_iff.1 (mem_range.1 hc))
      have e3 : q ^ (j + a - c) * (q * qi ^ a) = qi ^ c * q ^ (j + 1) := by
        rw [show j + a - c = m by omega]
        have : q ^ (c + m) = q ^ (j + a) := by rw [hm]
        rw [pow_add, pow_add] at this
        linear_combination q * qi ^ a * qi ^ c * this - q ^ m * q * qi ^ a * hk c
          + q ^ j * q * qi ^ c * hk a
      have e4 : q ^ (j + 1) * qbin q qi (p + (c + 1)) (j + 1) =
          qbin q qi (p + c) (j + 1) + q ^ (p + 1) * q ^ c * qbin q qi (p + c) j := by
        rw [← add_assoc, qbin_succ']
        rcases lt_or_ge (p + c) j with h | h
        · rw [qbin_eq_zero_of_lt q qi h]
          linear_combination qbin q qi (p + c) (j + 1) * hk (j + 1)
        · have : q ^ (j + 1) * q ^ (p + c - j) = q ^ (p + 1) * q ^ c := by
            rw [← pow_add, ← pow_add]; congr 1; omega
          linear_combination qbin q qi (p + c) (j + 1) * hk (j + 1) + qbin q qi (p + c) j * this
      rw [pow_succ (-(q * qi ^ a))]
      linear_combination -(qbin q qi (j + a) c * (-(q * qi ^ a)) ^ c *
        qbin q qi (p + (c + 1)) (j + 1)) * e3 - (qbin q qi (j + a) c * (-(q * qi ^ a)) ^ c * qi ^ c)
          * e4 - (qbin q qi (j + a) c * (-(q * qi ^ a)) ^ c * q ^ (p + 1) * qbin q qi (p + c) j) *
          hk c
    rw [sum_congr rfl this, ← mul_sum, ih]
    split_ifs <;> ring

end QOU.Mass.QuantumSl2
