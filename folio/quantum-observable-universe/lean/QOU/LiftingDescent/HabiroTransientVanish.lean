import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Group.Int.Units
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Knotted transients vanish in the Habiro evaluation

Owner card 2026-12-11 (*"Habiro cyclotomic evaluation"*): the transient sums of the descended
level-zero display are evaluated through Habiro's cyclotomic expansion. In that expansion the
coloured Jones polynomial of a knot `K` is `J'_N(K) = Σ_k C_k(K) P_k(N)`, where each `P_k(N)` is a
polynomial in `x = q^N` and `x⁻¹` that is even under `N ↦ −N`. The weights of the Peter–Weyl sums
(`[N]²` for `A`, `[M][N]` times a channel sum for `A ⊗ A`) keep that evenness, and they vanish at
`N = 0` because `[0] = 0`.

This file proves the algebraic step: the shift-invariant regularisation of `Σ_{N ≥ 1} f(N)`
for an even exponential polynomial `f(N) = Σ_m a_m q^{mN}` is `−f(0)/2`. Here `Σ_{N≥1} q^{mN}` is
continued to the unique `w_m` with `w_m (1 − q^m) = q^m` (`m ≠ 0`), and `Σ_{N≥1} 1` to the
`c` with `2c = −1` (`ζ(0) = −1/2`). So every Habiro term of every transient is regularised to `0`.

## Results

* `geometric_regular_pair`: `w_m + w_{−m} = −1` for the continued geometric sums.
* `even_regular_sum`: for `a_{−m} = a_m` on a symmetric support and `g_m + g_{−m} = −1`,
  `2 Σ a_m g_m = −Σ a_m`, that is, twice the regularised sum is `−f(0)`.
* `even_regular_sum_eq_zero`: if moreover `f(0) = Σ a_m = 0` and `2` is not a zero divisor, the
  regularised sum is `0`.

Over a commutative ring, with no division: the inverses are the hypotheses on `w_m` and `c`.
-/

namespace QOU.Descent.HabiroTransient

open scoped BigOperators

variable {R : Type*} [CommRing R]

/-- **The continued geometric sums pair to `−1`.** If `w (1 − x) = x` and `w' (1 − x⁻¹) = x⁻¹`
for a unit `x` with `1 − x` a unit, then `w + w' = −1`. -/
theorem geometric_regular_pair (x : Rˣ) (hu : IsUnit (1 - (x : R))) (w w' : R)
    (hw : w * (1 - x) = x) (hw' : w' * (1 - ↑x⁻¹) = ↑x⁻¹) : w + w' = -1 := by
  have hx : (x : R) * ↑x⁻¹ = 1 := Units.mul_inv x
  have h1 : w' * (1 - x) = -1 := by
    linear_combination (-(x : R)) * hw' + (-w' - 1) * hx
  have h2 : (w + w' + 1) * (1 - x) = 0 := by linear_combination hw + h1
  obtain ⟨u, hu⟩ := hu
  rw [← hu, Units.mul_left_eq_zero] at h2
  linear_combination h2

/-- **Even exponential sums regularise to `−f(0)/2`.** -/
theorem even_regular_sum (S : Finset ℤ) (hS : ∀ m ∈ S, -m ∈ S) (a g : ℤ → R)
    (ha : ∀ m, a (-m) = a m) (hg : ∀ m, g m + g (-m) = -1) :
    2 * ∑ m ∈ S, a m * g m = -∑ m ∈ S, a m := by
  have hre : ∑ m ∈ S, a m * g m = ∑ m ∈ S, a m * g (-m) := by
    refine Finset.sum_nbij' (fun m => -m) (fun m => -m) hS hS (fun m _ => neg_neg m)
      (fun m _ => neg_neg m) (fun m _ => ?_)
    simp only [neg_neg, ha]
  have hsum : ∑ m ∈ S, a m * (g m + g (-m)) = -∑ m ∈ S, a m := by
    simp only [hg, mul_neg, mul_one, Finset.sum_neg_distrib]
  rw [two_mul]
  calc ∑ m ∈ S, a m * g m + ∑ m ∈ S, a m * g m
      = ∑ m ∈ S, a m * g m + ∑ m ∈ S, a m * g (-m) := by rw [← hre]
    _ = ∑ m ∈ S, a m * (g m + g (-m)) := by
        rw [← Finset.sum_add_distrib]; exact Finset.sum_congr rfl fun m _ => by ring
    _ = -∑ m ∈ S, a m := hsum

/-- **A vanishing weight gives a vanishing regularised sum.** If `f(0) = Σ a_m = 0` (as for any
weight carrying the factor `[N]`, since `[0] = 0`) and `2` is not a zero divisor, then the
regularised sum `Σ a_m g_m` is `0`. -/
theorem even_regular_sum_eq_zero (S : Finset ℤ) (hS : ∀ m ∈ S, -m ∈ S) (a g : ℤ → R)
    (ha : ∀ m, a (-m) = a m) (hg : ∀ m, g m + g (-m) = -1) (h0 : ∑ m ∈ S, a m = 0)
    (h2 : ∀ r : R, 2 * r = 0 → r = 0) : ∑ m ∈ S, a m * g m = 0 :=
  h2 _ (by rw [even_regular_sum S hS a g ha hg, h0, neg_zero])

end QOU.Descent.HabiroTransient
