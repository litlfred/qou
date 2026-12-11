import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import QOU.Core.WholeWordRatioBound

/-!
# `WholeWordRatioBound`, step 1 of 2: `tail_le`

Split from `QOU.Transcendental.MassTheory.MTower.WholeWordRatioBound` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WholeWordRatioBound.lean`.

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

end QOU.MassTheory.MTower.WholeWordRatioBound
