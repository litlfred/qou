import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Finset.Powerset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.BigOperators.Group.Finset.Powerset

/-!
# The plain trace of a squared diagonal charge on an exterior object

On `Λ(E)` with letters `s` (`N = |s|`), a diagonal twist with letter charges `c i` acts on the basis
vector of the subset `S` by `Σ_{i ∈ S} c i`. Its squared plain trace is
`B = Σ_S (Σ_{i∈S} c i)²`, and

* `sum_powerset_sum`: `2 · Σ_S Σ_{i∈S} c i = 2^N · Σ_i c i`;
* `trace_sq_charge`: `4 · B = 2^N · (Σ_i (c i)² + (Σ_i c i)²)`,

that is `B = 2^(N−2) (Σ c² + (Σ c)²)` for `N ≥ 2`. This is arithmetic only: it does not say that a
crossing strength is the inverse of `B`. No `sorry`.
-/

namespace QOU.BraidsAndKnots.ExteriorChargeTrace

open Finset

variable {ι R : Type*} [DecidableEq ι] [CommRing R] (c : ι → R)

private theorem insert_sum {s t : Finset ι} {a : ι} (ha : a ∉ s) (ht : t ∈ s.powerset) :
    ∑ i ∈ insert a t, c i = c a + ∑ i ∈ t, c i :=
  sum_insert (fun h => ha (mem_powerset.mp ht h))

theorem sum_powerset_sum (s : Finset ι) :
    2 * ∑ S ∈ s.powerset, ∑ i ∈ S, c i = 2 ^ s.card * ∑ i ∈ s, c i := by
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih =>
    rw [sum_powerset_insert ha, sum_congr rfl (fun t ht => insert_sum c ha ht), sum_add_distrib,
      sum_const, card_powerset, card_insert_of_notMem ha, sum_insert ha, nsmul_eq_mul]
    push_cast
    linear_combination (2 : R) * ih

theorem trace_sq_charge (s : Finset ι) :
    4 * ∑ S ∈ s.powerset, (∑ i ∈ S, c i) ^ 2 =
      2 ^ s.card * (∑ i ∈ s, c i ^ 2 + (∑ i ∈ s, c i) ^ 2) := by
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih =>
    have h1 := sum_powerset_sum c s
    have h2 : ∑ t ∈ s.powerset, (∑ i ∈ insert a t, c i) ^ 2 =
        ∑ t ∈ s.powerset, (c a ^ 2 + 2 * c a * (∑ i ∈ t, c i) + (∑ i ∈ t, c i) ^ 2) :=
      sum_congr rfl (fun t ht => by rw [insert_sum c ha ht]; ring)
    rw [sum_powerset_insert ha, h2, sum_add_distrib, sum_add_distrib, sum_const, card_powerset,
      nsmul_eq_mul, ← mul_sum, card_insert_of_notMem ha, sum_insert ha, sum_insert ha]
    push_cast
    linear_combination (2 : R) * ih + (4 * c a) * h1

end QOU.BraidsAndKnots.ExteriorChargeTrace
