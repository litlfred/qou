import QOU.MassTheory.MarkovTraceClosedForm

/-!
# The trace-active set of an `A`-nucleon braid has at most `A` rows, for `A ≥ 2`

At the Markov parameter `z = q³/(q² + 1)` the trace on `n + 1` strands is carried by the diagrams
with at most two rows (`markov_trace_eq_sum_rows_le` at level `2`).  So for every `A ≥ 2` and every
element of the Hecke algebra, in particular every braid on `3A` strands, the blocks with more than
`A` rows contribute `0`.

* `weight_eq_zero_of_rows`: the weight of a diagram with more than two rows is `0`.
* `active_rows_le`: if the term of a block in the trace is not `0`, the block has at most two rows,
  hence at most `A` rows when `2 ≤ A`.

The bound uses only the trace.  It does not use how the braid is built from nucleons.

## Base ring (§7c)

Any commutative ring in which `q` and the `1 - q^m`, `m ≠ 0`, are units.
-/

namespace QOU.MassTheory.ActiveSetTwoRows

open QOU.SchurWeyl QOU.SchurWeyl.GenericParameter QOU.SchurWeyl.Seminormal
open QOU.MassTheory.MarkovTraceClosedForm

variable {R : Type*} [CommRing R] {q qi z : R}

/-- At `z = q³/(q² + 1)` the weight of a diagram with more than two rows is `0`. -/
theorem weight_eq_zero_of_rows (hg : GenericUnits q) (hz : z * (q ^ 2 + 1) = q ^ 3)
    {n : ℕ} (ν : {ν : YoungDiagram // ν.cells.card = n + 1}) (h : 2 < ν.1.colLen 0) :
    ocneanuWeight q z ν.1 = 0 := by
  rw [ocneanuWeight_eq_quotient hg (level_iff.2 (level_two hz)) ν, hookContent_pow_eq_zero _ h,
    zero_mul]

/-- **A block that contributes to the trace has at most `A` rows, for every `A ≥ 2`.**  The term of
the block `ν` in the Markov trace of `x` is `w_ν · tr(x | S^ν)`. -/
theorem active_rows_le (hqi : q * qi = 1) (hg : GenericUnits q) (hz : z * (q ^ 2 + 1) = q ^ 3)
    {A : ℕ} (hA : 2 ≤ A) {n : ℕ} (x : Hecke R q qi n)
    (ν : {ν : YoungDiagram // ν.cells.card = n + 1})
    (h : ocneanuWeight q z ν.1 * (SeminormalRep.seminormalRepOf q qi hqi hg n ν.2 x).trace ≠ 0) :
    ν.1.colLen 0 ≤ A := by
  by_contra hlt
  exact h (by rw [weight_eq_zero_of_rows hg hz ν (by omega), zero_mul])

/-- The trace is the sum over the diagrams with at most `A` rows, for every `A ≥ 2`. -/
theorem trace_eq_sum_rows_le (hqi : q * qi = 1) (hg : GenericUnits q)
    (hz : z * (q ^ 2 + 1) = q ^ 3) {A : ℕ} (hA : 2 ≤ A)
    (T : HeckeCoset.MarkovTraceFamily R q qi z) (n : ℕ) (x : Hecke R q qi n) :
    T.tr n x = ∑ ν : {ν : YoungDiagram // ν.cells.card = n + 1} with ν.1.colLen 0 ≤ A,
      ocneanuWeight q z ν.1 * (SeminormalRep.seminormalRepOf q qi hqi hg n ν.2 x).trace := by
  rw [markov_trace_eq_sum_rows_le hqi hg (level_two hz) T n x]
  refine Finset.sum_subset (fun ν h => ?_) fun ν _ h => ?_
  · rw [Finset.mem_filter] at h ⊢; exact ⟨h.1, h.2.trans hA⟩
  · rw [Finset.mem_filter, not_and] at h
    rw [weight_eq_zero_of_rows hg hz ν (not_le.1 (h (Finset.mem_univ _))), zero_mul]

end QOU.MassTheory.ActiveSetTwoRows
