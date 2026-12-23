import Mathlib.GroupTheory.Perm.Cycle.Type
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic

/-!
# At the classical point the Markov trace measures how far a word is from closing up

At `q = 1` the Hecke algebra `H_n(q)` becomes the group algebra of the symmetric group and a braid
word becomes a permutation `π`. The Ocneanu–Markov trace then takes the value `z ^ cost π`,
where `cost π = n − #cycles(π) = ∑ (ℓ − 1)` over the cycle lengths `ℓ`, the least number of
transpositions whose product is `π` (`ClassicalMarkovTrace.lean`, `tr_word`). This file proves the
combinatorics:

* `cost_eq_zero_iff` — `cost π = 0` exactly when `π = 1`;
* `cost_pow_eq_zero_iff` — `cost (π ^ m) = 0` exactly when the order of `π` divides `m`;
* `markov_pow_eq_one_iff` — for `0 < z < 1` in an ordered ring, `z ^ cost (π ^ m) = 1` exactly when
  the order of `π` divides `m`, and otherwise `z ^ cost (π ^ m) < 1`.

So at the classical point a power of a word reaches the identity's Markov value `1` exactly at the
multiples of its classical order.

-- Ref: [jones1987] V. F. R. Jones, Hecke algebra representations of braid groups and link
--   polynomials, Ann. Math. 126 (1987): the Ocneanu trace and its value on permutations.
-/

namespace QOU.ClassicalClosureOrder

open Equiv

variable {α : Type*} [Fintype α] [DecidableEq α]

/-- The Cayley cost `∑ (ℓ − 1)` over the cycle lengths: `n` minus the number of cycles. -/
def cost (π : Perm α) : ℕ := (π.cycleType.map (· - 1)).sum

/-- **Cost zero is the identity.** -/
theorem cost_eq_zero_iff (π : Perm α) : cost π = 0 ↔ π = 1 := by
  unfold cost
  constructor
  · intro h
    rw [← Perm.cycleType_eq_zero]
    by_contra hne
    obtain ⟨a, ha⟩ := Multiset.exists_mem_of_ne_zero hne
    have h2 := Perm.two_le_of_mem_cycleType ha
    have hmem : a - 1 ∈ π.cycleType.map (· - 1) := Multiset.mem_map_of_mem _ ha
    have hle := Multiset.le_sum_of_mem hmem
    omega
  · rintro rfl
    simp [Perm.cycleType_one]

/-- **A power closes up exactly at multiples of the order.** -/
theorem cost_pow_eq_zero_iff (π : Perm α) (m : ℕ) : cost (π ^ m) = 0 ↔ orderOf π ∣ m := by
  rw [cost_eq_zero_iff, orderOf_dvd_iff_pow_eq_one]

/-- **The classical Markov value of a power is `1` exactly at multiples of the order,** and is
smaller otherwise. -/
theorem markov_pow_eq_one_iff {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {z : R} (hz0 : 0 < z) (hz1 : z < 1) (π : Perm α) (m : ℕ) :
    (z ^ cost (π ^ m) = 1 ↔ orderOf π ∣ m) ∧
      (¬ orderOf π ∣ m → z ^ cost (π ^ m) < 1) := by
  have hlt : ¬ orderOf π ∣ m → z ^ cost (π ^ m) < 1 := fun h =>
    pow_lt_one₀ hz0.le hz1 (fun h0 => h ((cost_pow_eq_zero_iff π m).mp h0))
  refine ⟨⟨fun h => ?_, fun h => ?_⟩, hlt⟩
  · by_contra hn
    exact (hlt hn).ne h
  · rw [(cost_pow_eq_zero_iff π m).mpr h, pow_zero]

end QOU.ClassicalClosureOrder
