import HeckeTemperleyLieb.QHookDimensionBalanced
import Mathlib.Algebra.Order.Ring.GeomSum
import Mathlib.Tactic.Linarith

/-!
# Basic facts about the geometric `q`-integer

`qIntPoly q n = 1 + q + ⋯ + q^(n-1)` is the one definition of the geometric `q`-integer. This
file proves, once and over any commutative ring, the facts that the files using it need: the two
recursions, the value at `q = 1`, the telescoping identity, the addition and multiplication
formulas, the reversal `q ↦ q⁻¹`, compatibility with ring homomorphisms, and, over a strictly
ordered commutative ring, positivity, monotonicity in `n` and the lower bounds `1` and `q^(n-1)`.
-/

namespace QOU.Mass.QHookDimensionBalanced

open Finset

section Ring

variable {R : Type*} [CommRing R] (q : R)

/-- `[n+1] = [n] + q^n`. -/
theorem qIntPoly_succ (n : ℕ) : qIntPoly q (n + 1) = qIntPoly q n + q ^ n :=
  sum_range_succ _ n

/-- `[n+1] = 1 + q [n]`. -/
theorem qIntPoly_succ' (n : ℕ) : qIntPoly q (n + 1) = 1 + q * qIntPoly q n := by
  rw [qIntPoly, sum_range_succ', qIntPoly, mul_sum]
  simp [pow_succ', add_comm]

@[simp] theorem qIntPoly_one : qIntPoly q 1 = 1 := by simp [qIntPoly]

theorem qIntPoly_two : qIntPoly q 2 = 1 + q := by simp [qIntPoly, sum_range_succ]

/-- At `q = 1` the `q`-integer `[n]` is `n`. -/
@[simp] theorem qIntPoly_at_one (n : ℕ) : qIntPoly (1 : R) n = n := by simp [qIntPoly]

/-- `[n] (q - 1) = q^n - 1`. -/
theorem qIntPoly_mul_sub_one (n : ℕ) : qIntPoly q n * (q - 1) = q ^ n - 1 :=
  geom_sum_mul q n

/-- `(1 - q) [n] = 1 - q^n`. -/
theorem one_sub_mul_qIntPoly (n : ℕ) : (1 - q) * qIntPoly q n = 1 - q ^ n :=
  mul_neg_geom_sum q n

/-- `[n + j] = [n] + q^n [j]`. -/
theorem qIntPoly_add (n j : ℕ) : qIntPoly q (n + j) = qIntPoly q n + q ^ n * qIntPoly q j := by
  simp only [qIntPoly, sum_range_add, mul_sum, pow_add]

/-- `[n c]_q = [n]_q [c]_{q^n}`. -/
theorem qIntPoly_mul (n c : ℕ) :
    qIntPoly q (n * c) = qIntPoly q n * qIntPoly (q ^ n) c := by
  induction c with
  | zero => simp
  | succ c ih =>
    rw [Nat.mul_succ, qIntPoly_add, ih, qIntPoly_succ, ← pow_mul]
    ring

/-- The reversal: `y^(n-1) [n]_z = [n]_y` when `y z = 1`. -/
theorem pow_mul_qIntPoly_inv {y z : R} (h : y * z = 1) (n : ℕ) :
    y ^ (n - 1) * qIntPoly z n = qIntPoly y n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [qIntPoly_succ', qIntPoly_succ, ← ih, Nat.add_sub_cancel]
    rcases n with _ | n
    · simp
    · rw [Nat.add_sub_cancel]
      linear_combination y ^ n * qIntPoly z (n + 1) * h

/-- A ring homomorphism carries `[n]_q` to `[n]_{f q}`. -/
theorem map_qIntPoly {S : Type*} [CommRing S] (f : R →+* S) (n : ℕ) :
    f (qIntPoly q n) = qIntPoly (f q) n := by
  simp only [qIntPoly, map_sum, map_pow]

end Ring

section Order

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {q : R}

theorem qIntPoly_pos (hq : 0 < q) {n : ℕ} (hn : 0 < n) : 0 < qIntPoly q n :=
  sum_pos (fun _ _ => pow_pos hq _) ⟨0, mem_range.mpr hn⟩

/-- For `q ≥ 0` the `q`-integers increase with `n`. -/
theorem qIntPoly_mono (hq : 0 ≤ q) : Monotone (qIntPoly q) :=
  monotone_nat_of_le_succ fun n => by
    rw [qIntPoly_succ]; exact le_add_of_nonneg_right (pow_nonneg hq n)

/-- For `q > 0` the `q`-integers strictly increase with `n`. -/
theorem qIntPoly_strictMono (hq : 0 < q) : StrictMono (qIntPoly q) :=
  strictMono_nat_of_lt_succ fun n => by
    rw [qIntPoly_succ]; exact lt_add_of_pos_right _ (pow_pos hq n)

/-- For `q ≥ 0` and `n ≥ 1`, `1 ≤ [n]`. -/
theorem one_le_qIntPoly (hq : 0 ≤ q) {n : ℕ} (hn : 1 ≤ n) : 1 ≤ qIntPoly q n := by
  simpa using qIntPoly_mono hq hn

/-- For `q ≥ 0` and `n ≥ 1` the top power bounds the `q`-integer: `q^(n-1) ≤ [n]`. -/
theorem pow_le_qIntPoly (hq : 0 ≤ q) {n : ℕ} (hn : 1 ≤ n) : q ^ (n - 1) ≤ qIntPoly q n := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
  rw [Nat.add_sub_cancel, qIntPoly_succ]
  exact le_add_of_nonneg_left (by simpa using qIntPoly_mono hq (Nat.zero_le m))

/-- For `0 ≤ q ≤ 1`, `[n] ≤ n`. -/
theorem qIntPoly_le (h0 : 0 ≤ q) (h1 : q ≤ 1) (n : ℕ) : qIntPoly q n ≤ n := by
  calc qIntPoly q n ≤ ∑ _k ∈ range n, (1 : R) :=
        sum_le_sum fun _ _ => pow_le_one₀ h0 h1
    _ = n := by simp

/-- For `q ≥ 1`, `n ≤ [n]`. -/
theorem le_qIntPoly (h1 : 1 ≤ q) (n : ℕ) : (n : R) ≤ qIntPoly q n := by
  calc (n : R) = ∑ _k ∈ range n, (1 : R) := by simp
    _ ≤ qIntPoly q n := sum_le_sum fun _ _ => one_le_pow₀ h1

end Order

end QOU.Mass.QHookDimensionBalanced
