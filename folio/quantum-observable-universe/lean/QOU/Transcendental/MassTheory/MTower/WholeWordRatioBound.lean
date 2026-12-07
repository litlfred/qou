import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import QOU.Core.WholeWordRatioBound

/-!
# M_tower front F3d — an all-colour bound on the whole-word binding ratio (F10j(c)): the archimedean step

The algebraic part of this module lives in `QOU.Core.WholeWordRatioBound` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `tail_le` (kept with it, because their statements or proofs are analytic or use it: `tail_nonneg`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 tail_le
-/

namespace QOU.MassTheory.MTower.WholeWordRatioBound

/-- A tail of nonnegative weights times values in `[0, c]` is at most `c` times the weight tail. -/
theorem tail_le (w g : ℕ → ℝ) (c : ℝ) (K : ℕ) (hw : ∀ k, 0 ≤ w k) (hg0 : ∀ k, 0 ≤ g k)
    (hgc : ∀ k, g k ≤ c) (hs : Summable fun k => w (k + K + 1)) :
    ∑' k, w (k + K + 1) * g (k + K + 1) ≤ c * ∑' k, w (k + K + 1) := by
  have hs' : Summable fun k => c * w (k + K + 1) := hs.mul_left c
  rw [← tsum_mul_left]
  refine Summable.tsum_le_tsum (fun k => ?_) ?_ hs'
  · have := mul_le_mul_of_nonneg_left (hgc (k + K + 1)) (hw (k + K + 1))
    linarith [mul_comm (w (k + K + 1)) c]
  · refine Summable.of_nonneg_of_le (fun k => mul_nonneg (hw _) (hg0 _)) (fun k => ?_) hs'
    have := mul_le_mul_of_nonneg_left (hgc (k + K + 1)) (hw (k + K + 1))
    linarith [mul_comm (w (k + K + 1)) c]

/-- The same tail is nonnegative. -/
theorem tail_nonneg (w g : ℕ → ℝ) (K : ℕ) (hw : ∀ k, 0 ≤ w k) (hg0 : ∀ k, 0 ≤ g k) :
    0 ≤ ∑' k, w (k + K + 1) * g (k + K + 1) :=
  tsum_nonneg fun k => mul_nonneg (hw _) (hg0 _)

end QOU.MassTheory.MTower.WholeWordRatioBound
