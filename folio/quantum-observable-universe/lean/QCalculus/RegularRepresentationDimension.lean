import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.Derivative
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The generating function of the squared quantum integers and its finite part at `t = 1`

Over a commutative ring with `q * qi = 1` put `[0] = 0`, `[1] = 1`, `[m+2] = (q + qi)[m+1] - [m]`, and `u = q - qi`.

* `∑ [m]² t^m · (1 - q² t)(1 - t)(1 - qi² t) = t (1 + t)`.
* With `t = 1 - s` this function is `P(s) / s` for a power series `P`. Its finite part at `s = 0` depends on the coordinate:
  in a coordinate `w = s e(s)` with `e(s) = 1 + c s + ⋯` it is `b` with `u² b = 1 - 2 c`.
-/

namespace QCalculus.RegularRepresentation

open PowerSeries

universe v

variable {R : Type v} [CommRing R]

/-- The quantum integers. -/
def qn (q qi : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | m + 2 => (q + qi) * qn q qi (m + 1) - qn q qi m

theorem qn_mul {q qi : R} (hq : q * qi = 1) (m : ℕ) :
    (q - qi) * qn q qi m = q ^ m - qi ^ m ∧ (q - qi) * qn q qi (m + 1) = q ^ (m + 1) - qi ^ (m + 1) := by
  induction m with
  | zero => simp [qn]
  | succ m ih =>
    refine ⟨ih.2, ?_⟩
    rw [qn]
    linear_combination (q + qi) * ih.2 - ih.1 + (q ^ m - qi ^ m) * hq

/-- The generating function. -/
theorem gen {q qi : R} (hq : q * qi = 1) :
    (mk fun m => qn q qi m ^ 2) * ((1 - C (q ^ 2) * X) * (1 - X) * (1 - C (qi ^ 2) * X)) = X * (1 + X) := by
  set F : R⟦X⟧ := mk fun m => qn q qi m ^ 2
  have hc : (C (q ^ 2) : R⟦X⟧) * C (qi ^ 2) = 1 := by rw [← map_mul, ← mul_pow, hq, one_pow, map_one]
  obtain ⟨k, hk⟩ : ∃ k, k = q ^ 2 + 1 + qi ^ 2 := ⟨_, rfl⟩
  have hck : (C k : R⟦X⟧) = C (q ^ 2) + 1 + C (qi ^ 2) := by rw [hk, map_add, map_add, map_one]
  have e : F * ((1 - C (q ^ 2) * X) * (1 - X) * (1 - C (qi ^ 2) * X)) =
      F - C k * (F * X) + C k * (F * X * X) - F * X * X * X := by
    rw [hck]
    linear_combination (F * X ^ 2 - F * X ^ 3) * hc
  rw [e]
  ext n
  match n with
  | 0 => simp [F, qn]
  | 1 =>
    have : (coeff 1) (X * (1 + X) : R⟦X⟧) = 1 := by simp [coeff_succ_X_mul]
    rw [this]
    simp only [map_sub, map_add, coeff_C_mul, coeff_succ_mul_X, coeff_zero_mul_X, F, coeff_mk, qn]
    ring
  | 2 =>
    have : (coeff 2) (X * (1 + X) : R⟦X⟧) = 1 := by simp [coeff_succ_X_mul, coeff_one, coeff_X]
    rw [this]
    simp only [map_sub, map_add, coeff_C_mul, coeff_succ_mul_X, coeff_zero_mul_X, F, coeff_mk, qn]
    linear_combination 2 * hq - hk
  | n + 3 =>
    have : (coeff (n + 3)) (X * (1 + X) : R⟦X⟧) = 0 := by simp [coeff_succ_X_mul, coeff_one, coeff_X]
    rw [this]
    simp only [map_sub, map_add, coeff_C_mul, coeff_succ_mul_X, F, coeff_mk, qn]
    linear_combination (((q + qi) * qn q qi (n + 1) - qn q qi n) ^ 2 - qn q qi (n + 1) ^ 2) * (2 * hq - hk)

/-- `P(s) / s = a / w + b + w g(s)` in the coordinate `w = s e(s)`: the polar part is `a / w`, the finite part is `b`. -/
def IsLaurent (P e : R⟦X⟧) (a b : R) : Prop :=
  ∃ g : R⟦X⟧, P * e = C a + C b * (X * e) + (X * e) ^ 2 * g

theorem coeffs {P e : R⟦X⟧} {a b : R} (he : constantCoeff e = 1) (H : IsLaurent P e a b) :
    a = coeff 0 P ∧ b = coeff 1 P + coeff 0 P * coeff 1 e := by
  obtain ⟨g, hg⟩ := H
  have h0 := congrArg (coeff 0) hg
  have h1 := congrArg (coeff 1) hg
  have x : (X * e) ^ 2 * g = X * (X * (e ^ 2 * g)) := by ring
  rw [← coeff_zero_eq_constantCoeff_apply] at he
  rw [x] at h0 h1
  simp only [coeff_mul, Finset.Nat.antidiagonal_zero, Finset.sum_singleton, map_add, coeff_zero_C, he, coeff_zero_X, zero_mul,
    mul_zero, add_zero, mul_one] at h0
  rw [map_add, map_add, coeff_succ_X_mul, coeff_zero_X_mul, coeff_C_mul, coeff_succ_X_mul, he, coeff_C, coeff_mul] at h1
  simp only [Finset.Nat.antidiagonal_succ, Finset.Nat.antidiagonal_zero, Finset.sum_cons, Finset.map_singleton, Finset.sum_singleton,
    Function.Embedding.prodMap, Function.Embedding.coeFn_mk, Prod.map, Nat.succ_eq_add_one, zero_add, mul_one] at h1
  simp at h1
  refine ⟨h0.symm, ?_⟩
  rw [← h1, ← coeff_zero_eq_constantCoeff_apply, ← coeff_zero_eq_constantCoeff_apply, he]; ring

theorem exists_laurent (P : R⟦X⟧) {e : R⟦X⟧} (he : constantCoeff e = 1) : ∃ a b, IsLaurent P e a b := by
  have hi : e * invOfUnit e 1 = 1 := mul_invOfUnit e 1 (by simpa using he)
  set j := invOfUnit e 1
  refine ⟨coeff 0 P, coeff 1 (P * e), (mk fun n => coeff (n + 2) (P * e - C (coeff 1 (P * e)) * (X * e))) * j ^ 2, ?_⟩
  have k : P * e - C (coeff 1 (P * e)) * (X * e) - C (coeff 0 P) =
      X * (X * mk fun n => coeff (n + 2) (P * e - C (coeff 1 (P * e)) * (X * e))) := by
    have he0 : coeff 0 e = 1 := by rw [coeff_zero_eq_constantCoeff_apply, he]
    ext n
    match n with
    | 0 => simp [he]
    | 1 => simp [coeff_succ_X_mul, he]
    | n + 2 => simp [coeff_succ_X_mul]
  have m : e ^ 2 * j ^ 2 = 1 := by rw [← mul_pow, hi, one_pow]
  linear_combination k - X ^ 2 * (mk fun n => coeff (n + 2) (P * e - C (coeff 1 (P * e)) * (X * e))) * m

/-- **The regular representation: generating function, finite parts and the zeta value.** -/
theorem regular_representation_algebra {q qi : R} (hq : q * qi = 1) :
    -- the quantum integers and their generating function
    (∀ m, (q - qi) * qn q qi m = q ^ m - qi ^ m) ∧
    (mk fun m => qn q qi m ^ 2) * ((1 - C (q ^ 2) * X) * (1 - X) * (1 - C (qi ^ 2) * X)) = X * (1 + X) ∧
    -- `t = qi²` is a zero of the denominator, and the numerator there is `qi² (1 + qi²)`
    (1 - q ^ 2 * qi ^ 2) * (1 - qi ^ 2) * (1 - qi ^ 2 * qi ^ 2) = 0 ∧
    -- `P(s) = s F(1 - s)` exists when `(q - qi)²` is a unit
    (IsUnit ((q - qi) ^ 2) → ∃ P : R⟦X⟧, P * ((1 - C (q ^ 2) * (1 - X)) * (1 - C (qi ^ 2) * (1 - X))) = (1 - X) * (1 + (1 - X))) ∧
    -- its polar part and its finite part in every coordinate `w = s e(s)`, `e(0) = 1`
    (∀ P : R⟦X⟧, P * ((1 - C (q ^ 2) * (1 - X)) * (1 - C (qi ^ 2) * (1 - X))) = (1 - X) * (1 + (1 - X)) →
      (∀ e : R⟦X⟧, constantCoeff e = 1 → (∃ a b, IsLaurent P e a b) ∧ ∀ a b, IsLaurent P e a b →
        (q - qi) ^ 2 * a = -2 ∧ (q - qi) ^ 2 * b = 1 - 2 * coeff 1 e) ∧
      -- `w = 1 - t`
      (∀ a b, IsLaurent P 1 a b → (q - qi) ^ 2 * b = 1) ∧
      -- `w = 1/t - 1`, that is `(1 - s) e = 1`
      (∀ e a b, (1 - X) * e = 1 → IsLaurent P e a b → (q - qi) ^ 2 * b = -1) ∧
      -- `w = -log t`, that is `w' = 1 / (1 - s)`
      (∀ e a b, constantCoeff e = 1 → (1 - X) * d⁄dX (X * e) = 1 → IsLaurent P e a b → (q - qi) ^ 2 * b = 0) ∧
      -- every value occurs
      (IsUnit ((q - qi) ^ 2) → ∀ half : R, 2 * half = 1 → ∀ r : R, ∃ e : R⟦X⟧, constantCoeff e = 1 ∧
        ∀ a b, IsLaurent P e a b → b = r)) ∧
    -- the two geometric series, continued to their rational values, and the constant term
    (IsUnit ((q - qi) ^ 2) → ∀ a b Z : R, a * (1 - q ^ 2) = q ^ 2 → b * (1 - qi ^ 2) = qi ^ 2 → a + b = -1 ∧
      (2 * Z = -1 → a + b - 2 * Z = 0)) := by
  have hq2 : q ^ 2 * qi ^ 2 = 1 := by rw [← mul_pow, hq, one_pow]
  have hc : (C (q ^ 2) : R⟦X⟧) * C (qi ^ 2) = 1 := by rw [← map_mul, hq2, map_one]
  have main : ∀ P : R⟦X⟧, P * ((1 - C (q ^ 2) * (1 - X)) * (1 - C (qi ^ 2) * (1 - X))) = (1 - X) * (1 + (1 - X)) →
      ∀ e : R⟦X⟧, constantCoeff e = 1 → ∀ a b, IsLaurent P e a b →
        (q - qi) ^ 2 * a = -2 ∧ (q - qi) ^ 2 * b = 1 - 2 * coeff 1 e := by
    intro P hP e he a b H
    obtain ⟨rfl, rfl⟩ := coeffs he H
    have E : C ((q - qi) ^ 2) * (P * X) - C ((q - qi) ^ 2) * P + P * X * X = 2 - 3 * X + X * X := by
      simp only [map_pow, map_sub] at hc hP ⊢
      have hc1 : (C q : R⟦X⟧) * C qi = 1 := by rw [← map_mul, hq, map_one]
      linear_combination hP + (-P * (1 - X) ^ 2) * hc + (2 * P - 2 * P * X) * hc1
    have two : (2 : R⟦X⟧) = C 2 := (map_ofNat C 2).symm
    have three : (3 : R⟦X⟧) = C 3 := (map_ofNat C 3).symm
    rw [two, three] at E
    have E0 := congrArg (coeff 0) E
    have E1 := congrArg (coeff 1) E
    simp only [map_add, map_sub, coeff_C_mul, coeff_succ_mul_X, coeff_zero_mul_X, coeff_C, if_true, coeff_zero_X,
      one_ne_zero, if_false] at E0 E1
    constructor
    · linear_combination -E0
    · linear_combination -E1 - (1 + coeff 1 e) * E0
  refine ⟨fun m => (qn_mul hq m).1, gen hq, by rw [hq2]; ring, fun u => ?_, fun P hP => ⟨fun e he => ⟨exists_laurent P he, main P hP e he⟩,
    fun a b H => ?_, fun e a b he H => ?_, fun e a b he hd H => ?_, fun u half h2 r => ?_⟩, fun u a b Z ha hb => ?_⟩
  · set D : R⟦X⟧ := (1 - C (q ^ 2) * (1 - X)) * (1 - C (qi ^ 2) * (1 - X))
    obtain ⟨w, hw⟩ := u.neg
    have : D * invOfUnit D w = 1 := mul_invOfUnit D w (by
      rw [hw]; simp [D]; linear_combination hq2 - 2 * hq)
    exact ⟨(1 - X) * (1 + (1 - X)) * invOfUnit D w, by linear_combination (1 - X) * (1 + (1 - X)) * this⟩
  · have := (main P hP 1 (by simp) a b H).2
    rw [this]; simp [coeff_one]
  · have h0 := congrArg (coeff 0) he
    have h1 := congrArg (coeff 1) he
    rw [sub_mul, one_mul] at h0 h1
    simp only [map_sub, coeff_succ_X_mul, coeff_zero_X_mul, sub_zero, coeff_one, if_true, one_ne_zero, if_false] at h0 h1
    rw [(main P hP e (by rw [← coeff_zero_eq_constantCoeff_apply, h0]) a b H).2]
    linear_combination -2 * h1 - 2 * h0
  · have h1 := congrArg (coeff 1) hd
    rw [sub_mul, one_mul] at h1
    have he0 : coeff 0 e = 1 := by rw [coeff_zero_eq_constantCoeff_apply, he]
    simp only [map_sub, coeff_succ_X_mul, coeff_derivative, coeff_one, one_ne_zero, if_false, he0] at h1
    rw [(main P hP e he a b H).2]
    push_cast at h1
    linear_combination -h1
  · refine ⟨1 + C (half * (1 - (q - qi) ^ 2 * r)) * X, by simp, fun a b H => ?_⟩
    have := (main P hP _ (by simp) a b H).2
    refine u.mul_left_cancel (this.trans ?_)
    simp [coeff_one]
    linear_combination -(1 - (q - qi) ^ 2 * r) * h2
  · have key : a + b = -1 := by
      refine u.mul_left_cancel ?_
      linear_combination (-(1 - qi ^ 2)) * ha - (1 - q ^ 2) * hb + (-2 * (a + b) - 2) * hq + (a + b + 2) * hq2
    exact ⟨key, fun hZ => by linear_combination key - hZ⟩

end QCalculus.RegularRepresentation
