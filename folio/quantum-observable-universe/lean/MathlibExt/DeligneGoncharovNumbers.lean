import Mathlib.Data.Nat.Totient
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.LinearCombination

/-!
# The numbers `D(w, N)` of Deligne and Goncharov

For a level `N ≥ 1` these are the coefficients of the power series

* `(1 - t² - t³)⁻¹` if `N = 1`,
* `(1 - t - t²)⁻¹` if `N = 2`,
* `(1 - (φ(N)/2 + ν(N)) t + (ν(N) - 1) t²)⁻¹` if `N ≥ 3`,

where `φ` is Euler's function and `ν(N)` is the number of different prime factors of `N`. They are the bounds of
Deligne–Goncharov, *Groupes fondamentaux motiviques de Tate mixte*, 5.25, for the dimension of the span of the multiple
polylogarithm values of weight `w` at the `N`-th roots of unity. `φ(N)` is even for `N ≥ 3`, so all coefficients are
integers.

* `dgNumber_zero`, `dgNumber_one`: the first two numbers.
* `dgNumber_four`: `D(w, 4) = 2 ^ w`, the example after Proposition 1 in Zhao's paper.

-- Ref: [zhao2008-mpl-roots-of-unity] J. Zhao, arXiv:0810.1064, Proposition 1.
-/

set_option autoImplicit false

open PowerSeries

/-- The denominator of the generating function. -/
noncomputable def dgDenominator (N : ℕ) : ℤ⟦X⟧ :=
  if N = 1 then 1 - X ^ 2 - X ^ 3
  else if N = 2 then 1 - X - X ^ 2
  else 1 - C ((N.totient / 2 + N.primeFactors.card : ℕ) : ℤ) * X + C ((N.primeFactors.card : ℤ) - 1) * X ^ 2

/-- **The numbers `D(w, N)`**, the coefficients of the inverse of `dgDenominator N`. -/
noncomputable def dgNumber (w N : ℕ) : ℤ := coeff w (invOfUnit (dgDenominator N) 1)

theorem constantCoeff_dgDenominator (N : ℕ) : constantCoeff (dgDenominator N) = 1 := by
  unfold dgDenominator
  split_ifs <;> simp

/-- The generating function is the inverse of the denominator. -/
theorem dgDenominator_mul (N : ℕ) : dgDenominator N * mk (fun w => dgNumber w N) = 1 := by
  have h : mk (fun w => dgNumber w N) = invOfUnit (dgDenominator N) 1 := by ext w; simp [dgNumber]
  rw [h]
  exact mul_invOfUnit _ _ (by simp [constantCoeff_dgDenominator])

theorem dgNumber_zero (N : ℕ) : dgNumber 0 N = 1 := by
  have h := congrArg (coeff 0) (dgDenominator_mul N)
  simpa [coeff_zero_eq_constantCoeff, constantCoeff_dgDenominator] using h

/-- **The first number**: `0` for `N = 1`, `1` for `N = 2`, and `φ(N)/2 + ν(N)` for `N ≥ 3`. -/
theorem dgNumber_one (N : ℕ) : dgNumber 1 N =
    if N = 1 then 0 else if N = 2 then 1 else ((N.totient / 2 + N.primeFactors.card : ℕ) : ℤ) := by
  have h := congrArg (coeff 1) (dgDenominator_mul N)
  rw [coeff_mul] at h
  have h0 := dgNumber_zero N
  have hc : coeff 0 (dgDenominator N) = 1 := by
    rw [coeff_zero_eq_constantCoeff]; exact constantCoeff_dgDenominator N
  have ha : Finset.antidiagonal 1 = {(0, 1), (1, 0)} := rfl
  rw [ha, Finset.sum_pair (by decide)] at h
  simp only [coeff_mk, hc, h0, one_mul, mul_one, coeff_one, one_ne_zero, if_false] at h
  have h1 : dgNumber 1 N = -coeff 1 (dgDenominator N) := by linear_combination h
  have key : ∀ a b : ℤ, coeff 1 (1 - C a * X + C b * X ^ 2) = -a := fun a b => by
    rw [map_add, map_sub, coeff_C_mul, coeff_C_mul, coeff_one, coeff_X, coeff_X_pow]; simp
  rw [h1, dgDenominator]
  split_ifs
  · simp [coeff_X_pow, coeff_one]
  · simp [coeff_X_pow, coeff_X, coeff_one]
  · rw [key, neg_neg]

/-- `D(w, 4) = 2 ^ w`. -/
theorem dgNumber_four (w : ℕ) : dgNumber w 4 = 2 ^ w := by
  have hd : dgDenominator 4 = 1 - C 2 * X := by
    have h1 : (4 : ℕ).totient = 2 := by decide
    have h2 : (4 : ℕ).primeFactors.card = 1 := by
      rw [show 4 = 2 ^ 2 from rfl, Nat.primeFactors_prime_pow two_ne_zero Nat.prime_two]; rfl
    rw [dgDenominator, if_neg (by decide), if_neg (by decide), h1, h2]
    simp
  have h := congrArg (coeff w) (dgDenominator_mul 4)
  induction w with
  | zero => exact dgNumber_zero 4
  | succ w ih =>
    have h := congrArg (coeff (w + 1)) (dgDenominator_mul 4)
    rw [hd, sub_mul, one_mul, mul_assoc, map_sub, coeff_C_mul, coeff_succ_X_mul, coeff_mk, coeff_mk, coeff_one,
      if_neg (Nat.succ_ne_zero w), ih (congrArg (coeff w) (dgDenominator_mul 4))] at h
    rw [pow_succ]; linear_combination h

/-- The recursion at level `1`, the one of the Padovan numbers. -/
theorem dgNumber_rec (w : ℕ) : dgNumber (w + 3) 1 = dgNumber (w + 1) 1 + dgNumber w 1 := by
  have h := congrArg (coeff (w + 3)) (dgDenominator_mul 1)
  rw [dgDenominator, if_pos rfl, sub_mul, sub_mul, one_mul, map_sub, map_sub, coeff_X_pow_mul',
    coeff_X_pow_mul', if_pos (by omega), if_pos (by omega), coeff_mk, coeff_mk,
    coeff_mk, coeff_one, if_neg (by omega)] at h
  rw [show w + 3 - 2 = w + 1 by omega, show w + 3 - 3 = w by omega] at h
  linear_combination h

/-- `D(2, 1) = 1`. -/
theorem dgNumber_two_one : dgNumber 2 1 = 1 := by
  have h := congrArg (coeff 2) (dgDenominator_mul 1)
  rw [dgDenominator, if_pos rfl, sub_mul, sub_mul, one_mul, map_sub, map_sub, coeff_X_pow_mul',
    coeff_X_pow_mul', if_pos (by omega), if_neg (by omega), coeff_mk, coeff_mk,
    coeff_one, if_neg (by omega), Nat.sub_self, dgNumber_zero] at h
  linear_combination h

/-- `D(3, 1) = 1`. -/
theorem dgNumber_three_one : dgNumber 3 1 = 1 := by
  rw [show 3 = 0 + 3 from rfl, dgNumber_rec, zero_add, dgNumber_zero, dgNumber_one, if_pos rfl]; rfl
