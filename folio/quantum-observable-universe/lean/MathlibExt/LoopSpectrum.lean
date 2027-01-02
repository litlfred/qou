import MathlibExt.SplittingOrder

/-!
# The levels `[n][n+1]`: loop, sphere, and the sum of the inverses

* `loop_sub`: the value of a loop round spin `l`, minus its value on nothing, is `(q - q⁻¹)² [l][l+1]`.
* `sphere_level`: the level `[n]_(q⁻²) [n+1]_(q²)` of the operator `X₊X₋` on the quantum sphere is `q [n][n+1]`.
* `sum_inv`: `∑ 1/([n][n+1])` up to `N` is `[N]/[N+1]`, and `tail`: it misses `q⁻¹` by `q^(-(N+1))/[N+1]`.

Commutative rings; the inverses of the `q`-integers are given, where they are needed.
-/

namespace MathlibExt.LoopSpectrum

open Finset MathlibExt.SplittingOrder

variable {A : Type*} [CommRing A] (q : Aˣ)

theorem loop_sub (l : ℕ) :
    ((q ^ (2 * (l : ℤ) + 1) : Aˣ) : A) + (q ^ (-(2 * (l : ℤ) + 1)) : Aˣ) - ((q : A) + (q⁻¹ : Aˣ)) =
      ((q : A) - (q⁻¹ : Aˣ)) ^ 2 * (qNum q l * qNum q (l + 1)) := by
  have h1 := qNum_mul q l
  have h2 := qNum_mul q (l + 1)
  have e : ((q : A) - (q⁻¹ : Aˣ)) ^ 2 * (qNum q l * qNum q (l + 1)) =
      (qNum q l * ((q : A) - (q⁻¹ : Aˣ))) * (qNum q (l + 1) * ((q : A) - (q⁻¹ : Aˣ))) := by ring
  rw [e, h1, h2, sub_mul, mul_sub, mul_sub]
  simp only [← Units.val_mul, ← zpow_add]
  have a1 : (l : ℤ) + ((l + 1 : ℕ) : ℤ) = 2 * l + 1 := by push_cast; ring
  have a2 : (l : ℤ) + -((l + 1 : ℕ) : ℤ) = -1 := by push_cast; ring
  have a3 : -(l : ℤ) + ((l + 1 : ℕ) : ℤ) = 1 := by push_cast; ring
  have a4 : -(l : ℤ) + -((l + 1 : ℕ) : ℤ) = -(2 * l + 1) := by push_cast; ring
  rw [a1, a2, a3, a4, zpow_neg_one, zpow_one]; ring

theorem qNum_down (n : ℕ) :
    qNum q n * (q : A) = (q ^ (n : ℤ) : Aˣ) * ∑ i ∈ range n, ((q ^ (-2 : ℤ) : Aˣ) : A) ^ i := by
  rw [qNum, sum_mul, mul_sum]
  refine sum_congr rfl fun i _ => ?_
  rw [← Units.val_pow_eq_pow_val, ← Units.val_mul, ← Units.val_mul, ← zpow_natCast, ← zpow_mul, ← zpow_add, ← zpow_add_one]
  congr 2; ring

theorem qNum_up (n : ℕ) :
    qNum q (n + 1) * ((q ^ (n : ℤ) : Aˣ) : A) = ∑ i ∈ range (n + 1), ((q ^ (2 : ℤ) : Aˣ) : A) ^ i := by
  rw [qNum, sum_mul, ← sum_range_reflect]
  refine sum_congr rfl fun i hi => ?_
  have hi' : i ≤ n := Nat.lt_succ_iff.mp (mem_range.mp hi)
  rw [← Units.val_pow_eq_pow_val, ← Units.val_mul, ← zpow_natCast, ← zpow_mul, ← zpow_add]
  congr 2
  have : ((n + 1 - 1 - i : ℕ) : ℤ) = n - i := by omega
  rw [this]; push_cast; ring

theorem sphere_level (n : ℕ) :
    (∑ i ∈ range n, ((q ^ (-2 : ℤ) : Aˣ) : A) ^ i) * ∑ i ∈ range (n + 1), ((q ^ (2 : ℤ) : Aˣ) : A) ^ i =
      q * (qNum q n * qNum q (n + 1)) := by
  rw [← qNum_up]
  linear_combination (-qNum q (n + 1)) * qNum_down q n

theorem succ_eq (n : ℕ) : qNum q (n + 1) = q * qNum q n + (q ^ (-(n : ℤ)) : Aˣ) := by
  rw [qNum, sum_range_succ, qNum, mul_sum]
  congr 1
  · refine sum_congr rfl fun i _ => ?_
    rw [← Units.val_mul, ← zpow_one_add]; congr 2; push_cast; ring
  · congr 2; push_cast; ring

/-- `1/([n][n+1])` is the step of `[n]/[n+1]`. -/
theorem sq_sub (n : ℕ) : qNum q (n + 1) ^ 2 - qNum q n * qNum q (n + 2) = 1 := by
  induction n with
  | zero => simp [qNum]
  | succ n ih =>
    have h1 := succ_eq q n
    have h2 := succ_eq q (n + 1)
    have h3 := succ_eq q (n + 2)
    have e1 : ((q ^ (-((n + 1 : ℕ) : ℤ)) : Aˣ) : A) * q = (q ^ (-(n : ℤ)) : Aˣ) := by
      rw [← Units.val_mul, ← zpow_add_one]; congr 2; push_cast; ring
    have e2 : ((q ^ (-((n + 2 : ℕ) : ℤ)) : Aˣ) : A) * q = (q ^ (-((n + 1 : ℕ) : ℤ)) : Aˣ) := by
      rw [← Units.val_mul, ← zpow_add_one]; congr 2
    have h4 : qNum q (n + 2) * ((q : A) + (q⁻¹ : Aˣ)) = qNum q (n + 3) + qNum q (n + 1) := by
      have hq : (q : A) * (q⁻¹ : Aˣ) = 1 := Units.mul_inv q
      linear_combination (q⁻¹ : Aˣ) * h2 - h3 + qNum q (n + 1) * hq - (q⁻¹ : Aˣ) * e2 + ((q ^ (-((n + 2 : ℕ) : ℤ)) : Aˣ) : A) * hq
    have h5 : qNum q (n + 1) * ((q : A) + (q⁻¹ : Aˣ)) = qNum q (n + 2) + qNum q n := by
      have hq : (q : A) * (q⁻¹ : Aˣ) = 1 := Units.mul_inv q
      linear_combination (q⁻¹ : Aˣ) * h1 - h2 + qNum q n * hq - (q⁻¹ : Aˣ) * e1 + ((q ^ (-((n + 1 : ℕ) : ℤ)) : Aˣ) : A) * hq
    linear_combination ih + qNum q (n + 1) * h4 - qNum q (n + 2) * h5

theorem sum_inv (v : ℕ → A) (hv : ∀ n, qNum q (n + 1) * v n = 1) (N : ℕ) :
    ∑ n ∈ range N, v n * v (n + 1) = qNum q N * v N := by
  induction N with
  | zero => simp [qNum]
  | succ N ih =>
    rw [sum_range_succ, ih]
    linear_combination (-v N * v (N + 1)) * sq_sub q N + (qNum q (N + 1) * v (N + 1)) * hv N
      - (qNum q N * v N) * hv (N + 1)

theorem tail (v : ℕ → A) (hv : ∀ n, qNum q (n + 1) * v n = 1) (N : ℕ) :
    ((q⁻¹ : Aˣ) : A) - ∑ n ∈ range N, v n * v (n + 1) = (q ^ (-((N + 1 : ℕ) : ℤ)) : Aˣ) * v N := by
  have hq : (q : A) * (q⁻¹ : Aˣ) = 1 := Units.mul_inv q
  have e : ((q ^ (-((N + 1 : ℕ) : ℤ)) : Aˣ) : A) * q = (q ^ (-(N : ℤ)) : Aˣ) := by
    rw [← Units.val_mul, ← zpow_add_one]; congr 2; push_cast; ring
  rw [sum_inv q v hv]
  linear_combination (-((q⁻¹ : Aˣ) : A)) * hv N + (q⁻¹ : Aˣ) * v N * succ_eq q N + qNum q N * v N * hq
    - (q⁻¹ : Aˣ) * v N * e + ((q ^ (-((N + 1 : ℕ) : ℤ)) : Aˣ) : A) * v N * hq

end MathlibExt.LoopSpectrum
