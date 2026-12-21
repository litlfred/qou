import QOU.Transcendental.MathlibExt.StirlingRobbins.LogStirlingSeqDiffLeRobbins
import Mathlib.Analysis.SpecialFunctions.Stirling

/-!
# `StirlingRobbins`, step 2 of 9: `log_stirlingSeq_sub_le_robbins`

Split from `QOU.Transcendental.MathlibExt.StirlingRobbins` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 log_stirlingSeq_sub_le_robbins
-/

namespace MathlibExt
open Real Filter Stirling
open scoped Topology Nat

/-- The telescoped bound over any range: `log σ(n+1) − log σ(m+1) ≤
1/(12(n+1)) − 1/(12(m+1))` for `n ≤ m`. -/
theorem log_stirlingSeq_sub_le_robbins {n m : ℕ} (hnm : n ≤ m) :
    Real.log (stirlingSeq (n + 1)) - Real.log (stirlingSeq (m + 1))
      ≤ 1 / (12 * ((n : ℝ) + 1)) - 1 / (12 * ((m : ℝ) + 1)) := by
  induction m, hnm using Nat.le_induction with
  | base => simp
  | succ p hp ih =>
      have hstep := log_stirlingSeq_diff_le_robbins p
      push_cast at ih hstep ⊢
      ring_nf at ih hstep ⊢
      linarith
end MathlibExt
