import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# Is there a last tick?

Exact steps, with no measured value.

* `charge_period`: on the common centre of order `N` a charge `c` has the period `N / gcd N c`.
* `cycle_leaves_factor`: after a full cycle of the characters the clock has not returned: a factor
  greater than one is left.
* `equal_ticks_no_bound`: if every tick adds the same positive response, the sum passes every bound.
* `chain_of_returns`: the first `n` returns `a - a P a + a P a P a - …`, cleared of fractions.
* `returns_are_parallel`: if `b (1 + a P) = a` and `x a = 1`, then `b (x + P) = 1`: the sum of all returns
  is the law of parallel strands, conductances `x` and `P` add.
-/

namespace QOU.Electromagnetism.LastTick

theorem charge_period {G : Type*} [Monoid G] {z : G} {N c : ℕ} (hz : orderOf z = N)
    (hN : 0 < N) : orderOf (z ^ c) = N / N.gcd c := by
  subst hz
  exact (orderOf_pos_iff.mp hN).orderOf_pow z c

theorem cycle_leaves_factor {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {ζ t : R} {N : ℕ} (hN : N ≠ 0) (hζ : ζ ^ N = 1) (ht : 1 < t) : 1 < (ζ * t) ^ N := by
  rw [mul_pow, hζ, one_mul]
  exact one_lt_pow₀ ht hN

theorem equal_ticks_no_bound {R : Type*} [AddCommGroup R] [LinearOrder R] [IsOrderedAddMonoid R]
    [Archimedean R] {s : R} (hs : 0 < s) (B : R) : ∃ n : ℕ, B < n • s :=
  exists_lt_nsmul hs B

theorem chain_of_returns {R : Type*} [CommRing R] (a P : R) (n : ℕ) :
    (1 + a * P) * (a * ∑ k ∈ Finset.range n, (-(a * P)) ^ k) = a * (1 - (-(a * P)) ^ n) := by
  have h := mul_neg_geom_sum (-(a * P)) n
  linear_combination a * h

theorem returns_are_parallel {R : Type*} [CommRing R] {a b x P : R} (hb : b * (1 + a * P) = a)
    (hx : x * a = 1) : b * (x + P) = 1 := by
  linear_combination x * hb + (1 - b * P) * hx

end QOU.Electromagnetism.LastTick
