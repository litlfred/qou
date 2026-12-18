import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Ring.Defs

/-!
# O_q(SL2): normal-ordering recursion for `a^k d^k` (T2, relations only)

Generators `a b c d` of a `K`-algebra with `a b = q b a`, `c d = q d c`, `a d = 1 + q b c`.
Pure normal ordering (no Haar functional): 
`a^(k+1) d^(k+1) = a^k d^k + q^(2k+1) • (b a^k d^k c)`.
Applying a functional `h` gives `e_{k+1} = e_k + q^(2k+1) f_k` with `e_k = h(a^k d^k)`,
`f_m = h(b a^m d^m c)`.  No measured value enters.
-/

namespace QOU.PreTranscription
section OqSl2
variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]
variable (q : K) (a b c d : A)

theorem pow_a_b (hab : a * b = q • (b * a)) (m : ℕ) :
    a ^ m * b = q ^ m • (b * a ^ m) := by
  induction m with
  | zero => simp
  | succ m ih =>
    calc a ^ (m + 1) * b = a ^ m * (a * b) := by rw [pow_succ, mul_assoc]
      _ = q • (a ^ m * b * a) := by rw [hab, mul_smul_comm, mul_assoc]
      _ = q • (q ^ m • (b * a ^ m) * a) := by rw [ih]
      _ = q ^ (m + 1) • (b * a ^ (m + 1)) := by
        rw [smul_mul_assoc, smul_smul, mul_assoc, ← pow_succ, ← pow_succ']

theorem c_pow_d (hcd : c * d = q • (d * c)) (m : ℕ) :
    c * d ^ m = q ^ m • (d ^ m * c) := by
  induction m with
  | zero => simp
  | succ m ih =>
    calc c * d ^ (m + 1) = (c * d ^ m) * d := by rw [pow_succ, mul_assoc]
      _ = q ^ m • (d ^ m * (c * d)) := by rw [ih, smul_mul_assoc, mul_assoc]
      _ = q ^ (m + 1) • (d ^ (m + 1) * c) := by
        rw [hcd, mul_smul_comm, smul_smul, ← mul_assoc, ← pow_succ, ← pow_succ]

theorem ad_pow_step (hab : a * b = q • (b * a)) (hcd : c * d = q • (d * c))
    (had : a * d = 1 + q • (b * c)) (k : ℕ) :
    a ^ (k + 1) * d ^ (k + 1) = a ^ k * d ^ k + q ^ (2 * k + 1) • (b * (a ^ k * d ^ k) * c) := by
  have h1 : a ^ (k + 1) * d ^ (k + 1) = a ^ k * (a * d) * d ^ k := by
    rw [pow_succ, pow_succ']; simp only [mul_assoc]
  have h2 : a ^ k * (b * c) * d ^ k = q ^ (2 * k) • (b * (a ^ k * d ^ k) * c) := by
    calc a ^ k * (b * c) * d ^ k = (a ^ k * b) * (c * d ^ k) := by simp only [mul_assoc]
      _ = (q ^ k • (b * a ^ k)) * (q ^ k • (d ^ k * c)) := by
        rw [pow_a_b q a b hab, c_pow_d q c d hcd]
      _ = q ^ (2 * k) • (b * (a ^ k * d ^ k) * c) := by
        rw [smul_mul_smul_comm, ← pow_add, ← two_mul]; simp only [mul_assoc]
  rw [h1, had, mul_add, add_mul, mul_one, mul_smul_comm, smul_mul_assoc, h2, smul_smul,
    ← pow_succ']
end OqSl2
end QOU.PreTranscription
