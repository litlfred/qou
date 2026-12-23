import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Group.Center

/-!
# QOU.MassTheory.JetPrefixBlockIdempotent — the graded piece of a block filtration

Lean side of [`def:jet-prefix-block-idempotent`](jet-prefix-gb-filtration.md).
A filtration by sums of whole Wedderburn blocks has graded pieces cut out by
central idempotents. For pairwise orthogonal idempotents `e i` (`e i * e j = 0`
for `i ≠ j`):

* `sum_idempotent`: `ε = Σ_{i ∈ s} e i` is idempotent, so `x ↦ x ε` is a
  projection (`mul_eps_idem`);
* `mul_eps_of_disjoint`: `ε_s ε_t = 0` for disjoint level sets, so the graded
  pieces of different levels are orthogonal.
-/

namespace QOU.MassTheory.JetPrefixBlockIdempotent

open Finset

variable {R ι : Type*} [Ring R] [DecidableEq ι]

theorem sum_mul_sum_orth (e : ι → R) (horth : ∀ i j, i ≠ j → e i * e j = 0)
    (s t : Finset ι) : (∑ i ∈ s, e i) * (∑ j ∈ t, e j) = ∑ i ∈ s ∩ t, e i * e i := by
  rw [sum_mul_sum]
  have inner : ∀ i ∈ s, ∑ j ∈ t, e i * e j = if i ∈ t then e i * e i else 0 := by
    intro i _
    split_ifs with hi
    · exact sum_eq_single_of_mem i hi fun j _ hji => horth i j (Ne.symm hji)
    · exact sum_eq_zero fun j hj => horth i j (fun h => hi (h ▸ hj))
  rw [sum_congr rfl inner, ← sum_filter, filter_mem_eq_inter]

/-- A sum of pairwise orthogonal idempotents is idempotent. -/
theorem sum_idempotent (e : ι → R) (hidem : ∀ i, e i * e i = e i)
    (horth : ∀ i j, i ≠ j → e i * e j = 0) (s : Finset ι) :
    (∑ i ∈ s, e i) * (∑ i ∈ s, e i) = ∑ i ∈ s, e i := by
  rw [sum_mul_sum_orth e horth, inter_self]
  exact sum_congr rfl fun i _ => hidem i

/-- Multiplying by `ε` is a projection: `(x ε) ε = x ε`. -/
theorem mul_eps_idem (e : ι → R) (hidem : ∀ i, e i * e i = e i)
    (horth : ∀ i j, i ≠ j → e i * e j = 0) (s : Finset ι) (x : R) :
    x * (∑ i ∈ s, e i) * (∑ i ∈ s, e i) = x * (∑ i ∈ s, e i) := by
  rw [mul_assoc, sum_idempotent e hidem horth]

/-- The idempotents of disjoint level sets are orthogonal. -/
theorem mul_eps_of_disjoint (e : ι → R) (horth : ∀ i j, i ≠ j → e i * e j = 0)
    (s t : Finset ι) (hst : Disjoint s t) :
    (∑ i ∈ s, e i) * (∑ j ∈ t, e j) = 0 := by
  rw [sum_mul_sum_orth e horth, disjoint_iff_inter_eq_empty.mp hst, sum_empty]

end QOU.MassTheory.JetPrefixBlockIdempotent
