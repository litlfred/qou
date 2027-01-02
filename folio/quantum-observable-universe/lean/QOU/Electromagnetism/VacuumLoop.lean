/-
A loop of the charge line, summed over its charges, round a line of charge `n`.

`Q m` is the twist of the charge `m`, and `B m n` is the full turn of `m` round `n`. The first two
theorems complete the square: a loop of framing `-1` changes the framing of the line it goes round
by `+1`. The third is the loop of framing `0`, which admits no charge that it can see. The last one
is the sign: with weights that are not negative, such a sum is never smaller for a charged line
than for an uncharged one.
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Topology.Algebra.InfiniteSum.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

open Finset

namespace QOU.Electromagnetism.VacuumLoop

section Square

variable {R : Type*} [CommRing R] {G : Type*} [AddCommGroup G] (Q : G → Rˣ) (B : G → G → Rˣ)

private theorem term (h : ∀ m n, Q (m - n) * B m n = Q m * Q n) (m n : G) :
    (((Q m)⁻¹ * B m n : Rˣ) : R) = (Q n : R) * ((Q (m - n))⁻¹ : Rˣ) := by
  rw [← Units.val_mul, Units.val_inj, inv_mul_eq_iff_eq_mul, ← mul_assoc, ← h m n,
    mul_right_comm, mul_inv_cancel, one_mul]

/-- The whole-number charges with one twist `U` are an instance. -/
theorem integer_charges (U : Rˣ) (m n : ℤ) :
    U ^ ((m - n) * (m - n)) * U ^ (2 * m * n) = U ^ (m * m) * U ^ (n * n) := by
  rw [← zpow_add, ← zpow_add]
  congr 1
  ring

/-- **Framing `-1`, finitely many charges.** The sum is the twist of the charge `n`, times a
constant. A subgroup of charges is the case where `G` is that subgroup, so `n` must lie in it. -/
theorem sum_framing_neg_one [Fintype G] (h : ∀ m n, Q (m - n) * B m n = Q m * Q n) (n : G) :
    ∑ m, (((Q m)⁻¹ * B m n : Rˣ) : R) = (Q n : R) * ∑ m, (((Q m)⁻¹ : Rˣ) : R) := by
  simp only [term Q B h, ← mul_sum]
  exact congrArg _ (Equiv.sum_comp (Equiv.subRight n) fun m => (((Q m)⁻¹ : Rˣ) : R))

/-- **Framing `-1`, infinitely many charges,** whenever the sum without a charge converges. -/
theorem tsum_framing_neg_one [TopologicalSpace R] [IsTopologicalRing R] [T2Space R]
    (h : ∀ m n, Q (m - n) * B m n = Q m * Q n)
    (hs : Summable fun m => (((Q m)⁻¹ : Rˣ) : R)) (n : G) :
    ∑' m, (((Q m)⁻¹ * B m n : Rˣ) : R) = (Q n : R) * ∑' m, (((Q m)⁻¹ : Rˣ) : R) := by
  simp only [term Q B h]
  have hs' : Summable fun m => (((Q (m - n))⁻¹ : Rˣ) : R) :=
    (Equiv.subRight n).summable_iff.2 hs
  rw [hs'.tsum_mul_left]
  exact congrArg _ (Equiv.tsum_eq (Equiv.subRight n) fun m => (((Q m)⁻¹ : Rˣ) : R))

/-- **Framing `0`.** If some charge `a` sees the line, with the full turn `b a`, then the sum is
killed by `b a - 1`. In a ring without zero divisors it is zero. -/
theorem sum_framing_zero [Fintype G] (b : G → R) (hb : ∀ m a, b (m + a) = b a * b m) (a : G) :
    (b a - 1) * ∑ m, b m = 0 := by
  have h : ∑ m, b (m + a) = ∑ m, b m := Equiv.sum_comp (Equiv.addRight a) b
  simp only [hb, ← mul_sum] at h
  rw [sub_mul, h, one_mul, sub_self]

end Square

section Sign

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private theorem two_le {a b : R} (ha : 0 < a) (hab : a * b = 1) : 2 ≤ a + b := by
  rcases le_total 1 a with h | h
  · have hb : b ≤ 1 := by
      by_contra hb
      nlinarith
    nlinarith [mul_nonneg (sub_nonneg.2 h) (sub_nonneg.2 hb)]
  · have hb : 1 ≤ b := by
      by_contra hb
      nlinarith
    nlinarith [mul_nonneg (sub_nonneg.2 h) (sub_nonneg.2 hb)]

/-- **A vacuum loop with positive weights never costs a charge anything.** The loop has the weight
`w m ≥ 0` for the charges `m` and `-m`, and `x` is the full turn of the unit charge round the line,
a positive number with inverse `y`. The sum is at least the sum for a line that is not seen
(`x = y = 1`). No form of `w` is assumed. -/
theorem charge_not_suppressed (s : Finset ℕ) (w : ℕ → R) (hw : ∀ m ∈ s, 0 ≤ w m) {x y : R}
    (hx : 0 < x) (hxy : x * y = 1) :
    ∑ m ∈ s, w m * 2 ≤ ∑ m ∈ s, w m * (x ^ m + y ^ m) :=
  sum_le_sum fun m hm => mul_le_mul_of_nonneg_left
    (two_le (pow_pos hx m) (by rw [← mul_pow, hxy, one_pow])) (hw m hm)

end Sign

end QOU.Electromagnetism.VacuumLoop
