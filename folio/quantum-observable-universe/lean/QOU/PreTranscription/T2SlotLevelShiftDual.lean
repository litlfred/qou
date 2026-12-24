import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# N18 (extensivity on the levels of a slot) and its q-difference dual (stratum V2)

The slot levels are one dilation orbit of weights `t · rᵐ` (in the paper `r = q⁻²`).
Extensivity on the levels says the slot generating function is the product over levels,
`P(x) = ∏ₘ (1 + x t rᵐ)`. Its dual is a first-order q-difference equation in the fugacity:
shifting every level by one step removes exactly one factor,
`(1 + x t) · P(r x) = P(x)` (up to the far factor, which tends to `1`).

Over any commutative ring (no field, no matrix, no order):

* `level_shift_finite`: the finite product over `M` levels satisfies
  `(1 + x t) · P_M(r x) = P_M(x) · (1 + x t r^M)`;
* `LevelShiftRec`: the coefficient form of the q-difference equation,
  `(1 - r^{k+1}) c_{k+1} = t r^k c_k`;
* `levelShift_unique`: when every `1 - r^{k+1}` is a non-zero-divisor, a solution is fixed by `c₀`;
* `levelShift_divided_power`: every solution has the divided-power (Euler) form
  `(∏_{i<k} (1 - r^{i+1})) · c_k = t^k r^{0+1+⋯+(k-1)} c₀`,
  the clearing used in N20's divided-power positivity.
-/

namespace QOU.PreTranscription.T2SlotLevelShiftDual

open Finset

variable {R : Type*} [CommRing R]

/-- Product over the first `M` levels of the slot with weights `t rᵐ`, at fugacity `x`. -/
def slotProd (t r x : R) (M : ℕ) : R := ∏ m ∈ range M, (1 + x * t * r ^ m)

theorem level_shift_finite (t r x : R) :
    ∀ M, (1 + x * t) * slotProd t r (r * x) M = slotProd t r x M * (1 + x * t * r ^ M)
  | 0 => by simp [slotProd]
  | M + 1 => by
      have ih := level_shift_finite t r x M
      simp only [slotProd, prod_range_succ] at ih ⊢
      linear_combination (1 + r * x * t * r ^ M) * ih

/-- Coefficient form of the level-shift q-difference equation. -/
def LevelShiftRec (t r : R) (c : ℕ → R) : Prop :=
  ∀ k, (1 - r ^ (k + 1)) * c (k + 1) = t * r ^ k * c k

theorem levelShift_unique (t r : R)
    (hreg : ∀ k (y : R), (1 - r ^ (k + 1)) * y = 0 → y = 0)
    (c d : ℕ → R) (hc : LevelShiftRec t r c) (hd : LevelShiftRec t r d) (h0 : c 0 = d 0) :
    ∀ k, c k = d k
  | 0 => h0
  | k + 1 => by
      have ih := levelShift_unique t r hreg c d hc hd h0 k
      have := hreg k (c (k + 1) - d (k + 1)) (by rw [mul_sub, hc k, hd k, ih]; ring)
      exact sub_eq_zero.mp this

/-- Triangular exponent `0 + 1 + ⋯ + (k - 1)`. -/
def tri (k : ℕ) : ℕ := ∑ i ∈ range k, i

theorem levelShift_divided_power (t r : R) (c : ℕ → R) (hc : LevelShiftRec t r c) :
    ∀ k, (∏ i ∈ range k, (1 - r ^ (i + 1))) * c k = t ^ k * r ^ tri k * c 0
  | 0 => by simp [tri]
  | k + 1 => by
      have ih := levelShift_divided_power t r c hc k
      rw [prod_range_succ, tri, sum_range_succ, ← tri, pow_add, pow_succ]
      have := hc k
      linear_combination (∏ i ∈ range k, (1 - r ^ (i + 1))) * this + t * r ^ k * ih

end QOU.PreTranscription.T2SlotLevelShiftDual
