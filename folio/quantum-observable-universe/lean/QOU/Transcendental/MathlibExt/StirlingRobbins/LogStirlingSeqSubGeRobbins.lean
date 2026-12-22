import QOU.Transcendental.MathlibExt.StirlingRobbins.LogStirlingSeqDiffGeRobbins
import Mathlib.Analysis.SpecialFunctions.Stirling

/-!
# `StirlingRobbins`, step 6 of 9: `log_stirlingSeq_sub_ge_robbins`

Split from `QOU.Transcendental.MathlibExt.StirlingRobbins` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 log_stirlingSeq_sub_ge_robbins
-/

namespace MathlibExt
open Real Filter Stirling
open scoped Topology Nat

/-- The telescoped lower bound over any range. -/
theorem log_stirlingSeq_sub_ge_robbins {n m : ℕ} (hnm : n ≤ m) :
    1 / (12 * ((n : ℝ) + 1) + 1) - 1 / (12 * ((m : ℝ) + 1) + 1)
      ≤ Real.log (stirlingSeq (n + 1)) - Real.log (stirlingSeq (m + 1)) := by
  induction m, hnm using Nat.le_induction with
  | base => simp
  | succ p hp ih =>
      have hstep := log_stirlingSeq_diff_ge_robbins p
      push_cast at ih hstep ⊢
      ring_nf at ih hstep ⊢
      linarith
end MathlibExt
