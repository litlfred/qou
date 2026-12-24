import BraidKnotOctonion.QuantumBinomialSums

/-!
# Coefficients of the quasi-`R`-matrix on monomials

`rBin q qi b c n = q^{n(n−1)/2} (q − qi)^n [b] [b−1] ⋯ [b−n+1] · [c, n]` is the coefficient of the
`n`-th term of the quasi-`R`-matrix of `U_q(sl₂)` on a monomial `x₁₁^a x₂₁^b x₁₂^c x₂₂^d` of a quantum
`2 × 2` matrix. It is defined over any commutative ring. The three recursions
`rBin_succ`, `rBin_succ_left`, `rBin_succ_right` determine it when the `[n+1]` are units.
-/

namespace QOU.Mass.QuantumSl2

open QOU.SchurWeyl.QSchurWeightIdempotent Finset

variable {R : Type*} [CommRing R] {q qi : R}

/-- `[b] [b−1] ⋯ [b−n+1]`. -/
def qfall (q qi : R) (b n : ℕ) : R := ∏ i ∈ range n, qintOf q qi (b - i)

lemma qfall_succ (b n : ℕ) : qfall q qi b (n + 1) = qfall q qi b n * qintOf q qi (b - n) :=
  prod_range_succ _ _

lemma qfall_succ_left (b n : ℕ) :
    qfall q qi (b + 1) (n + 1) = qintOf q qi (b + 1) * qfall q qi b n := by
  rw [qfall, prod_range_succ', mul_comm]
  congr 1
  exact prod_congr rfl fun i _ => by rw [Nat.add_sub_add_right]

/-- `[b] ⋯ [b−n+1] = [n]! [b, n]`. -/
lemma qfall_eq (b n : ℕ) :
    qfall q qi b n = qfactOf q qi n * qbin q qi b n := by
  induction n with
  | zero => cases b <;> simp [qfall, qfactOf, qbin]
  | succ n ih =>
    rw [qfall_succ, ih, qfactOf_succ, mul_assoc, mul_assoc, qbin_absorb]; ring

lemma qfall_eq_zero {b n : ℕ} (h : b < n) : qfall q qi b n = 0 :=
  prod_eq_zero (mem_range.2 h) (by rw [Nat.sub_self, qintOf_zero])

/-- The coefficient of the `n`-th term of the quasi-`R`-matrix. -/
def rBin (q qi : R) (b c n : ℕ) : R :=
  q ^ n.choose 2 * (q - qi) ^ n * qfall q qi b n * qbin q qi c n

@[simp] lemma rBin_zero (b c : ℕ) : rBin q qi b c 0 = 1 := by cases c <;> simp [rBin, qfall, qbin]

lemma rBin_eq_zero {b c n : ℕ} (h : b < n ∨ c < n) : rBin q qi b c n = 0 := by
  rcases h with h | h
  · rw [rBin, qfall_eq_zero h, mul_zero, zero_mul]
  · rw [rBin, qbin_eq_zero_of_lt q qi h, mul_zero]

lemma pow_choose_succ (n : ℕ) : q ^ (n + 1).choose 2 = q ^ n * q ^ n.choose 2 := by
  rw [Nat.choose_succ_succ' n 1, Nat.choose_one_right, pow_add]

/-- `[n+1] r(b, c, n+1) = q^n (q − qi) [b−n] [c−n] r(b, c, n)`. -/
lemma rBin_succ (b c n : ℕ) : qintOf q qi (n + 1) * rBin q qi b c (n + 1) =
    q ^ n * (q - qi) * qintOf q qi (b - n) * qintOf q qi (c - n) * rBin q qi b c n := by
  rw [rBin, rBin, qfall_succ, pow_choose_succ, pow_succ (q - qi)]
  have h := qbin_absorb (q := q) (qi := qi) c n
  linear_combination q ^ n * q ^ n.choose 2 * (q - qi) ^ n * (q - qi) * qfall q qi b n *
    qintOf q qi (b - n) * h

/-- `[n+1] r(b+1, c, n+1) = q^n (q − qi) [b+1] [c−n] r(b, c, n)`. -/
lemma rBin_succ_left (b c n : ℕ) :
    qintOf q qi (n + 1) * rBin q qi (b + 1) c (n + 1) =
      q ^ n * (q - qi) * qintOf q qi (b + 1) * qintOf q qi (c - n) * rBin q qi b c n := by
  rw [rBin, rBin, qfall_succ_left, pow_choose_succ, pow_succ (q - qi)]
  have h := qbin_absorb (q := q) (qi := qi) c n
  linear_combination q ^ n * q ^ n.choose 2 * (q - qi) ^ n * (q - qi) * qfall q qi b n *
    qintOf q qi (b + 1) * h

/-- `[n+1] r(b, c+1, n+1) = q^n (q − qi) [b−n] [c+1] r(b, c, n)`. -/
lemma rBin_succ_right (b c n : ℕ) :
    qintOf q qi (n + 1) * rBin q qi b (c + 1) (n + 1) =
      q ^ n * (q - qi) * qintOf q qi (b - n) * qintOf q qi (c + 1) * rBin q qi b c n := by
  rw [rBin, rBin, qfall_succ, pow_choose_succ, pow_succ (q - qi)]
  have h := qbin_succ_absorb (q := q) (qi := qi) c n
  linear_combination q ^ n * q ^ n.choose 2 * (q - qi) ^ n * (q - qi) * qfall q qi b n *
    qintOf q qi (b - n) * h

/-- `[n+1] r(b+1, c+1, n+1) = q^n (q − qi) [b+1] [c+1] r(b, c, n)`. -/
lemma rBin_succ_succ (b c n : ℕ) :
    qintOf q qi (n + 1) * rBin q qi (b + 1) (c + 1) (n + 1) =
      q ^ n * (q - qi) * qintOf q qi (b + 1) * qintOf q qi (c + 1) * rBin q qi b c n := by
  rw [rBin, rBin, qfall_succ_left, pow_choose_succ, pow_succ (q - qi)]
  have h := qbin_succ_absorb (q := q) (qi := qi) c n
  linear_combination q ^ n * q ^ n.choose 2 * (q - qi) ^ n * (q - qi) * qfall q qi b n *
    qintOf q qi (b + 1) * h

/-- `[b] r(b−1, c, n) = [b−n] r(b, c, n)`. -/
lemma rBin_pred (b c n : ℕ) :
    qintOf q qi b * rBin q qi (b - 1) c n = qintOf q qi (b - n) * rBin q qi b c n := by
  cases b with
  | zero => simp
  | succ b =>
    have h : qintOf q qi (b + 1) * qfall q qi b n =
        qintOf q qi (b + 1 - n) * qfall q qi (b + 1) n := by
      rw [← qfall_succ_left, qfall_succ, mul_comm]
    rw [rBin, rBin, Nat.add_sub_cancel]
    linear_combination q ^ n.choose 2 * (q - qi) ^ n * qbin q qi c n * h

/-- A telescoping sum of vectors. -/
lemma sum_telescope {V : Type*} [AddCommGroup V] [Module R V] (U : ℕ → V) (f g : ℕ → R) (N : ℕ)
    (h0 : f 0 = 0) (hN : g N = 0) (h : ∀ n < N, f (n + 1) + g n = 0) :
    ∑ n ∈ range (N + 1), (f n • U n + g n • U (n + 1)) = 0 := by
  rw [sum_add_distrib, sum_range_succ', sum_range_succ (fun n => g n • U (n + 1)), h0, hN, zero_smul,
    zero_smul, add_zero, add_zero, ← sum_add_distrib]
  exact sum_eq_zero fun n hn => by rw [← add_smul, h n (mem_range.1 hn), zero_smul]

end QOU.Mass.QuantumSl2
