import QOU.QuantumGroup.QuantumPlaneSchurPairing

set_option autoImplicit false

/-!
# The Haar weights of two consecutive degrees, and the shape `q⁻¹ / ([n+1][n+2])`

`h` is an invariant functional on `O_q(SU(2))` with the moments `[m+1]_{q²} h(ζ^m) = (−q)^m` (the
Haar state is one). Over a commutative ring in which the quantum integers involved are units:

* `haar_forward`: `[n+1] · h(αⁿ δⁿ) = q⁻ⁿ`.
* `haar_backward`: `[n+1] · h(δⁿ αⁿ) = qⁿ`.
* `haar_consecutive`: `[n+1][n+2] · h(δⁿ αⁿ) · h(αⁿ⁺¹ δⁿ⁺¹) = q⁻¹`.

* `coupling_eq_haar`: for `n = 8`, a solution `a` of the relation `[9][10] a = q⁻¹` of
  `prop:em-coupling-projection` is that product of two Haar weights.
* `torus_crossing`: for a torus knot, crossings `(p-1) r` equal `(p-1)(r-1) + (p-1)`, twice the genus
  plus the strands less one. At equal genus one more strand is one more crossing, as for the pair
  `T(2,9)`, `T(3,5)` (`carrier_crossings`).

This rewrites the coupling and does not derive it. The degree 8 and the order of the four factors are
choices, and nothing here says that the product is the strength of a force.
-/

namespace QOU.QuantumGroup.HaarConsecutiveDegrees

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2 Finset
open QOU.QuantumGroup.QuantumPlaneCoactionSpectrum QOU.QuantumGroup.QuantumPlaneSchurOrthogonality
open QOU.QuantumGroup.QuantumPlaneSchurPairing

variable {R : Type*} [CommRing R] (q : Rˣ)

local notation "qi" => (((q⁻¹ : Rˣ) : R))

theorem pow_mul_qi_pow (n : ℕ) : (q : R) ^ n * qi ^ n = 1 := by
  rw [← mul_pow, Units.mul_inv, one_pow]

/-- `[n+1]_{q²} = qⁿ [n+1]`. -/
theorem qSqNum_eq_sym (n : ℕ) : qSqNum q n = (q : R) ^ n * sym (q : R) qi (n + 1) := by
  induction n with
  | zero => simp [qSqNum]
  | succ n ih =>
    rw [qSqNum_succ, ih, sym_succ' (n + 1)]
    linear_combination (-(q : R) ^ n * sym (q : R) qi (n + 1)) * q.mul_inv

/-- The product of the ladder ratios of degree `n` is `qⁿ [n]!`. -/
theorem prod_ladderRatio (n : ℕ) : ∏ i ∈ range n, ladderRatio q n i = (q : R) ^ n * symFact q n := by
  have h1 : ∏ i ∈ range n, sym (q : R) qi (n - i) = symFact q n := by
    rw [symFact, ← prod_range_reflect]
    refine prod_congr rfl fun i hi => ?_
    rw [show n - (n - 1 - i) = i + 1 by have := mem_range.1 hi; omega]
  have h2 : ∏ i ∈ range n, qi ^ (n - i - 1) = ∏ i ∈ range n, qi ^ i := by
    rw [← prod_range_reflect]
    exact prod_congr rfl fun i hi => by
      rw [show n - (n - 1 - i) - 1 = i by have := mem_range.1 hi; omega]
  have h3 : (∏ i ∈ range n, (q : R) ^ (i + 1)) * ∏ i ∈ range n, qi ^ i = (q : R) ^ n := by
    rw [← prod_mul_distrib, ← card_range n, ← prod_const, card_range]
    exact prod_congr rfl fun i _ => by linear_combination (q : R) * pow_mul_qi_pow q i
  simp only [ladderRatio, prod_mul_distrib]
  rw [h1, h2, h3, mul_comm]

variable {h : OqSU2 R q → R} (hh : IsInvariant q h)
  (hmom : ∀ m, qSqNum q m * h (zetaB q ^ m) = (-(q : R)) ^ m)
include hh hmom

/-- **`[n+1] · h(αⁿ δⁿ) = q⁻ⁿ`.** -/
theorem haar_forward {n : ℕ} (hu : IsUnit (qsqFact q n)) :
    sym (q : R) qi (n + 1) * h (α q ^ n * δ q ^ n) = qi ^ n := by
  have e := pair_closed q hh hmom n 0 (j := 0) (by omega)
  rw [mc_zero, show n + 0 - 0 = 0 + n by omega, mc_top] at e
  simp only [symFact, range_zero, prod_empty, pow_zero, mul_one, one_mul, mul_zero, add_zero,
    qsqFact, prod_range_succ] at e
  rw [qsqFact] at hu
  have e' : qSqNum q n * h (α q ^ n * δ q ^ n) = 1 := hu.mul_left_cancel (by linear_combination e)
  rw [qSqNum_eq_sym] at e'
  linear_combination qi ^ n * e' - sym (q : R) qi (n + 1) * h (α q ^ n * δ q ^ n) *
    pow_mul_qi_pow q n

/-- **`[n+1] · h(δⁿ αⁿ) = qⁿ`.** -/
theorem haar_backward {n : ℕ} (hu : IsUnit (qsqFact q n)) (hs : IsUnit (symFact q n)) :
    sym (q : R) qi (n + 1) * h (δ q ^ n * α q ^ n) = (q : R) ^ n := by
  have e := pair_closed q hh hmom 0 n (j := n) (by omega)
  have t := mc_top q 0 n
  rw [zero_add] at t
  rw [show 0 + n - n = 0 by omega, t, mc_zero, zero_add, prod_ladderRatio] at e
  have e' : qSqNum q n * h (δ q ^ n * α q ^ n) = (q : R) ^ (2 * n) := by
    refine (hu.mul hs).mul_left_cancel ?_
    have s : (-1 : R) ^ n * (-(q : R)) ^ n = (q : R) ^ n := by rw [← mul_pow]; ring
    simp only [pow_zero, one_mul, mul_one, zero_mul, qsqFact, prod_range_succ, range_zero,
      prod_empty] at e ⊢
    linear_combination e + (q : R) ^ n * symFact q n * (∏ i ∈ range n, qSqNum q i) * s
  rw [qSqNum_eq_sym] at e'
  linear_combination qi ^ n * e' + ((q : R) ^ n - sym (q : R) qi (n + 1) *
    h (δ q ^ n * α q ^ n)) * pow_mul_qi_pow q n

/-- **Two consecutive degrees: `[n+1][n+2] · h(δⁿ αⁿ) · h(αⁿ⁺¹ δⁿ⁺¹) = q⁻¹`.** -/
theorem haar_consecutive {n : ℕ} (hu : IsUnit (qsqFact q (n + 1))) (hs : IsUnit (symFact q n)) :
    sym (q : R) qi (n + 1) * sym (q : R) qi (n + 2) *
      (h (δ q ^ n * α q ^ n) * h (α q ^ (n + 1) * δ q ^ (n + 1))) = qi := by
  have hu' : IsUnit (qsqFact q n) := by
    rw [qsqFact, prod_range_succ] at hu
    exact isUnit_of_mul_isUnit_left hu
  have a := haar_backward q hh hmom hu' hs
  have b := haar_forward q hh hmom hu
  calc _ = (sym (q : R) qi (n + 1) * h (δ q ^ n * α q ^ n)) *
        (sym (q : R) qi (n + 1 + 1) * h (α q ^ (n + 1) * δ q ^ (n + 1))) := by ring
    _ = qi := by rw [a, b, pow_succ, ← mul_assoc, pow_mul_qi_pow, one_mul]

/-- **The coupling as a product of two Haar weights.** If `[9][10] a = q⁻¹`, then
`a = h(δ⁸ α⁸) · h(α⁹ δ⁹)`. -/
theorem coupling_eq_haar (hu : IsUnit (qsqFact q 9)) (hs : IsUnit (symFact q 10)) {a : R}
    (ha : sym (q : R) qi 9 * sym (q : R) qi 10 * a = qi) :
    a = h (δ q ^ 8 * α q ^ 8) * h (α q ^ 9 * δ q ^ 9) := by
  have h8 : IsUnit (symFact q 8 * (sym (q : R) qi 9 * sym (q : R) qi 10)) := by
    have e : symFact q 10 = symFact q 8 * (sym (q : R) qi 9 * sym (q : R) qi 10) := by
      simp only [symFact, prod_range_succ, mul_assoc]
    rwa [← e]
  refine (isUnit_of_mul_isUnit_right h8).mul_left_cancel ?_
  rw [ha]
  exact (haar_consecutive q hh hmom (n := 8) hu (isUnit_of_mul_isUnit_left h8)).symm

omit hh hmom in
/-- Crossings of the torus knot on `p + 1` strands with `r + 1` turns: twice the genus, plus `p`. -/
theorem torus_crossing (p r : ℕ) : p * (r + 1) = p * r + p := Nat.mul_succ p r

omit hh hmom in
/-- `T(2,9)` and `T(3,5)`: twice the genus is `8` for both, with `8 + 1` and `8 + 2` crossings. -/
theorem carrier_crossings :
    (2 - 1) * (9 - 1) = 8 ∧ (3 - 1) * (5 - 1) = 8 ∧ (2 - 1) * 9 = 8 + 1 ∧ (3 - 1) * 5 = 8 + 2 := by
  decide

end QOU.QuantumGroup.HaarConsecutiveDegrees
