import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Euler-sequence reindexing for the Gauss multiplication formula

Pure finite algebra, over any commutative ring, behind the Euler-product proof of
Gauss multiplication.  The Pochhammer-type products
`∏_{k<n} ∏_{j<M} (x + e·k + j)` and `∏_{m<n·M} (x + e·m)` agree when `n·e = 1`:
the index `m = k + n·j` runs over `range (n·M)` exactly once.  No transcendental
function is named.
-/

namespace QOU.Core.GammaEulerSequenceReindex

open Finset

variable {R : Type*} [CommRing R]

/-- Block reindexing: `range (n*M)` splits into `M` blocks of length `n`. -/
theorem prod_range_mul_blocks (f : ℕ → R) (n M : ℕ) :
    ∏ m ∈ range (n * M), f m = ∏ j ∈ range M, ∏ k ∈ range n, f (n * j + k) := by
  induction M with
  | zero => simp
  | succ M ih =>
    rw [Nat.mul_succ, Finset.prod_range_add, ih, Finset.prod_range_succ]

/-- Pochhammer reindexing: with `n * e = 1`, the double product of shifted Pochhammer
factors equals the single product over `range (n*M)` with step `e`. -/
theorem pochhammer_reindex (x e : R) (n M : ℕ) (hn : (n : R) * e = 1) :
    ∏ k ∈ range n, ∏ j ∈ range M, (x + e * k + j)
      = ∏ m ∈ range (n * M), (x + e * m) := by
  rw [prod_range_mul_blocks (fun m => x + e * (m : R)) n M, Finset.prod_comm]
  refine Finset.prod_congr rfl fun j _ => Finset.prod_congr rfl fun k _ => ?_
  push_cast
  have : e * ((n : R) * j) = j := by
    calc e * ((n : R) * j) = ((n : R) * e) * j := by ring
      _ = j := by rw [hn]; ring
  linear_combination (-1 : R) * this
