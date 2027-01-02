import Mathlib.Algebra.BigOperators.Group.Finset.Powerset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Graded charge moments on an exterior object vanish at low order

On `Λ(E)` with letters `s` and letter charges `c i`, the state of the subset `S` has charge
`Q_S = Σ_{i ∈ S} c i` and grading `(−1)^{|S|}`. The graded moment of order `k` is
`A_k(s) = Σ_S (−1)^{|S|} Q_S^k`.

* `moment_step`: removing one letter `a`, `A_k(insert a s) = Σ_S (−1)^{|S|} (Q_S^k − (c a + Q_S)^k)`.
* `moment_zero`, `moment_one`, `moment_two`: `A_0 = 0` for one letter or more, `A_1 = 0` for two or more,
  `A_2 = 0` for three or more, for any charges in any commutative ring.

So a condition "the graded sum of `Q²` vanishes" holds automatically on every exterior object with at least
three letters, and fixes nothing. No `sorry`.
-/

namespace QOU.BraidsAndKnots.GradedChargeMoments

open Finset

variable {ι R : Type*} [DecidableEq ι] [CommRing R] (c : ι → R)

/-- The graded moment of order `k`. -/
def moment (k : ℕ) (s : Finset ι) : R :=
  ∑ S ∈ s.powerset, (-1 : R) ^ S.card * (∑ i ∈ S, c i) ^ k

theorem moment_step (k : ℕ) {a : ι} {s : Finset ι} (ha : a ∉ s) :
    moment c k (insert a s) =
      ∑ S ∈ s.powerset, (-1 : R) ^ S.card * ((∑ i ∈ S, c i) ^ k - (c a + ∑ i ∈ S, c i) ^ k) := by
  unfold moment
  rw [sum_powerset_insert ha, ← sum_add_distrib]
  refine sum_congr rfl fun S hS => ?_
  have haS : a ∉ S := fun h => ha (mem_powerset.mp hS h)
  rw [card_insert_of_notMem haS, sum_insert haS, pow_succ]
  ring

theorem moment_zero_insert {a : ι} {s : Finset ι} (ha : a ∉ s) : moment c 0 (insert a s) = 0 := by
  rw [moment_step c 0 ha]; simp

theorem moment_zero {s : Finset ι} (hs : s.Nonempty) : moment c 0 s = 0 := by
  obtain ⟨a, haS⟩ := hs
  rw [← insert_erase haS]; exact moment_zero_insert c (notMem_erase a s)

theorem moment_one_insert {a : ι} {s : Finset ι} (ha : a ∉ s) :
    moment c 1 (insert a s) = -(c a) * moment c 0 s := by
  rw [moment_step c 1 ha]; unfold moment
  rw [mul_sum]; refine sum_congr rfl fun S _ => ?_; ring

theorem moment_two_insert {a : ι} {s : Finset ι} (ha : a ∉ s) :
    moment c 2 (insert a s) = -(c a) ^ 2 * moment c 0 s - 2 * c a * moment c 1 s := by
  rw [moment_step c 2 ha]; unfold moment
  rw [mul_sum, mul_sum, ← sum_sub_distrib]; refine sum_congr rfl fun S _ => ?_; ring

theorem moment_one {s : Finset ι} (hs : 2 ≤ s.card) : moment c 1 s = 0 := by
  obtain ⟨a, haS⟩ : s.Nonempty := card_pos.mp (by omega)
  rw [← insert_erase haS, moment_one_insert c (notMem_erase a s),
    moment_zero c (card_pos.mp (by rw [card_erase_of_mem haS]; omega)), mul_zero]

theorem moment_two {s : Finset ι} (hs : 3 ≤ s.card) : moment c 2 s = 0 := by
  obtain ⟨a, haS⟩ : s.Nonempty := card_pos.mp (by omega)
  have h := card_erase_of_mem haS
  rw [← insert_erase haS, moment_two_insert c (notMem_erase a s),
    moment_zero c (card_pos.mp (by omega)), moment_one c (by omega)]
  ring

end QOU.BraidsAndKnots.GradedChargeMoments
