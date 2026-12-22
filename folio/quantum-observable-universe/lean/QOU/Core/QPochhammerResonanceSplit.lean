import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Splitting `∏ (1 - x qᵏ)` where `x qᵏ` crosses `1` (beans `qou-rgmv`, `qou-lpl9`)

For `x > 1` and `q < 1` the factors `1 - x qᵏ` change sign once, at an index `K`.
This file records the algebra that turns the product into products whose argument is
below `1`. It holds over any commutative ring.

* `lower_split`: put `w = (x qᴷ)⁻¹`. Since `x q^(K-j) · w qʲ = 1`, each factor below the
  crossing is `1 - x q^(K-j) = -(x q^(K-j)) (1 - w qʲ)`. The lower half is therefore a
  monomial times the product of the `1 - w qʲ`.
* `lower_complete`: that product, times the full product with argument `q/x = w q^(K+1)`,
  is again one product. So the truncated half needs no estimate of its own: it is a
  quotient of two products of full length.
* `upper_split`: the factors above the crossing, with the first one taken out.
* `linear_part_bounds`: the monomial's exponent sum, `2 s Σ_{k≤K} (ℓ - k L)`, lies within
  a multiple of `s` of `ℓ²`. In the application `ℓ = log x`, `L = -log q`, `s = 1 - q`.
* `crossing_neighbours`: the two arguments `z = x q^(K+1)` and `w` lie in `[q, 1]` and keep
  their distance from `1`.
-/

namespace QOU.QPochhammer.ResonanceSplit
open Finset

section Ring
variable {R : Type*} [CommRing R]

/-- Below the crossing, in reversed order. -/
theorem lower_split {x q w : R} {K : ℕ} (hw : x * q ^ K * w = 1) :
    ∏ k ∈ range (K + 1), (1 - x * q ^ k)
      = (-1) ^ (K + 1) * (∏ k ∈ range (K + 1), x * q ^ k)
        * ∏ j ∈ range (K + 1), (1 - w * q ^ j) := by
  rw [← prod_range_reflect (fun j => 1 - w * q ^ j) (K + 1), mul_assoc, ← prod_mul_distrib]
  have h1 : ((-1 : R)) ^ (K + 1) = ∏ _k ∈ range (K + 1), (-1 : R) := by simp
  rw [h1, ← prod_mul_distrib]
  refine prod_congr rfl fun k hk => ?_
  have hk' : k + (K + 1 - 1 - k) = K := by have := mem_range.1 hk; omega
  have h2 : x * q ^ k * (w * q ^ (K + 1 - 1 - k)) = 1 := by
    rw [← hw, ← hk', pow_add]
    simp only [hk']
    ring
  linear_combination -h2

/-- The reversed lower half, completed by the product with argument `w q^(K+1)`. -/
theorem lower_complete (q w : R) (K N : ℕ) :
    (∏ j ∈ range (K + 1), (1 - w * q ^ j)) * ∏ j ∈ range N, (1 - w * q ^ (K + 1) * q ^ j)
      = (1 - w) * ∏ j ∈ range (K + N), (1 - w * q * q ^ j) := by
  have h := prod_range_add (fun j => 1 - w * q ^ j) (K + 1) N
  have e : K + 1 + N = (K + N) + 1 := by omega
  rw [e, prod_range_succ'] at h
  simp only [pow_zero, mul_one] at h
  rw [show (∏ j ∈ range N, (1 - w * q ^ (K + 1) * q ^ j))
      = ∏ j ∈ range N, (1 - w * q ^ (K + 1 + j)) from
    prod_congr rfl fun j _ => by rw [pow_add q (K + 1) j]; ring, ← h, mul_comm]
  exact congrArg _ (prod_congr rfl fun j _ => by ring)

/-- The first factor of a product, taken out. -/
theorem first_factor (y q : R) (N : ℕ) :
    ∏ j ∈ range (N + 1), (1 - y * q ^ j)
      = (1 - y) * ∏ j ∈ range N, (1 - q * y * q ^ j) := by
  rw [prod_range_succ', pow_zero, mul_one, mul_comm]
  exact congrArg _ (prod_congr rfl fun j _ => by ring)

/-- Above the crossing, with the first factor taken out. -/
theorem upper_split (x q : R) (K m : ℕ) :
    ∏ k ∈ range (K + 1 + (m + 1)), (1 - x * q ^ k)
      = (∏ k ∈ range (K + 1), (1 - x * q ^ k))
        * ((1 - x * q ^ (K + 1)) * ∏ j ∈ range m, (1 - x * q ^ (K + 1) * q * q ^ j)) := by
  rw [prod_range_add, prod_range_succ' _ m]
  congr 1
  rw [mul_comm]
  simp only [add_zero]
  exact congrArg _ (prod_congr rfl fun j _ => by ring)

/-- `2 Σ_{k≤K} (ℓ - k L) = 2 (K+1) ℓ - K (K+1) L`. -/
theorem two_mul_sum_linear (l L : R) (K : ℕ) :
    2 * ∑ k ∈ range (K + 1), (l - k * L) = 2 * (K + 1) * l - K * (K + 1) * L := by
  induction K with
  | zero => simp
  | succ K ih => rw [sum_range_succ, mul_add, ih]; push_cast; ring

end Ring

/-- **The monomial part.** Suppose `K L ≤ ℓ ≤ (K+1) L` and `L - s ≤ L s`, `0 ≤ s ≤ L ≤ 1`.
Then `2 s Σ_{k≤K} (ℓ - k L)` lies between `ℓ² - s ℓ²` and `ℓ² + s (ℓ + 1)`. -/
theorem linear_part_bounds {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]
    {s l L : F} {K : ℕ} (hs : 0 ≤ s) (hL : 0 < L) (hsL : s ≤ L) (hL1 : L ≤ 1)
    (hLs : L - s ≤ L * s) (h1 : K * L ≤ l) (h2 : l ≤ (K + 1) * L) :
    l ^ 2 - s * l ^ 2 ≤ 2 * (s * ∑ k ∈ range (K + 1), (l - k * L)) ∧
      2 * (s * ∑ k ∈ range (K + 1), (l - k * L)) ≤ l ^ 2 + s * (l + 1) := by
  have hK : (0 : F) ≤ K := Nat.cast_nonneg K
  set a : F := (K + 1) * L with ha
  have e : L * (2 * (s * ∑ k ∈ range (K + 1), (l - k * L)))
      = L * l ^ 2 + (s - L) * l ^ 2 + s * (a * L - (a - l) ^ 2) := by
    have h := two_mul_sum_linear l L K
    linear_combination L * s * h + s * (2 * l - a - (K + 1) * L + L) * ha
  have d0 : 0 ≤ a - l := by linarith
  have d1 : a - l ≤ L := by linarith [show a = K * L + L by rw [ha]; ring]
  have aL : L ≤ a := by nlinarith
  have hsq : (a - l) ^ 2 ≤ L * L := by nlinarith
  have b0 : 0 ≤ a * L - (a - l) ^ 2 := by nlinarith
  have b1 : a * L - (a - l) ^ 2 ≤ L * (l + 1) := by nlinarith [sq_nonneg (a - l)]
  have hl2 := sq_nonneg l
  constructor
  · refine le_of_mul_le_mul_left ?_ hL
    rw [e]
    nlinarith [mul_nonneg hs b0, mul_le_mul_of_nonneg_right hLs hl2]
  · refine le_of_mul_le_mul_left ?_ hL
    rw [e]
    nlinarith [mul_le_mul_of_nonneg_left b1 hs, mul_nonneg (sub_nonneg.2 hsL) hl2]

/-- **The two neighbours of the crossing.** Let `P > 1 ≥ P q` and `P w = 1`. Then `P q` and
`w` lie in `[q, 1]`, and if `P` and `P q` keep distance `e (1 - q)` from `1`, then `P q` and
`w` keep distance `f (1 - q)`, where `e = 2 f` and `q ≥ 1/2`. -/
theorem crossing_neighbours {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]
    {P q w f : F} (hP : 1 < P) (hPq : P * q ≤ 1) (hw : P * w = 1) (hq : 1 ≤ 2 * q)
    (hq1 : q < 1) (hf : 0 < f) (h1 : 2 * f * (1 - q) ≤ P - 1)
    (h2 : 2 * f * (1 - q) ≤ 1 - P * q) :
    (0 < w ∧ q ≤ w ∧ w < 1 ∧ f * (1 - q) ≤ 1 - w) ∧ q ≤ P * q ∧ f * (1 - q) ≤ 1 - P * q := by
  have hs : 0 < f * (1 - q) := mul_pos hf (by linarith)
  have hP0 : 0 < P := by linarith
  have hw0 : 0 < w := (pos_iff_pos_of_mul_pos (by rw [hw]; exact one_pos)).1 hP0
  have hqw : q ≤ w := by
    have h := mul_le_mul_of_nonneg_right hPq hw0.le
    linarith [show P * q * w = q by linear_combination q * hw]
  have h3 : w * (2 * f * (1 - q)) ≤ 1 - w := by
    have h := mul_le_mul_of_nonneg_left h1 hw0.le
    linarith [show w * (P - 1) = 1 - w by linear_combination hw]
  have h4 : f * (1 - q) ≤ w * (2 * f * (1 - q)) := by
    have h := mul_le_mul_of_nonneg_right (show (1 : F) ≤ 2 * w by linarith) hs.le
    linarith
  refine ⟨⟨hw0, hqw, by linarith, by linarith⟩, ?_, by linarith⟩
  have h := mul_le_mul_of_nonneg_right hP.le (show 0 ≤ q by linarith)
  linarith

end QOU.QPochhammer.ResonanceSplit
