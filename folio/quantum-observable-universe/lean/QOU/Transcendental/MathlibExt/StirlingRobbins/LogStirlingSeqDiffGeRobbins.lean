import QOU.Transcendental.MathlibExt.StirlingRobbins.LogFactorialLeStirlingRobbins
import Mathlib.Analysis.SpecialFunctions.Stirling

/-!
# `StirlingRobbins`, step 5 of 9: `log_stirlingSeq_diff_ge_robbins`

Split from `QOU.Transcendental.MathlibExt.StirlingRobbins` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 log_stirlingSeq_diff_ge_robbins
-/

namespace MathlibExt
open Real Filter Stirling
open scoped Topology Nat

/-! ### The matching lower bound

Robbins' other half.  Remarkably it needs no series estimate at all: the terms
are all nonnegative, so the sum dominates its FIRST term `⅓·x`, and that alone
already beats the telescoping gap.  The margin is exactly `24m+1`:

    ⅓·x ≥ 1/(12(m+1)+1) − 1/(12(m+2)+1)
      ⟺  36(2m+3)² ≤ (12m+13)(12m+25)
      ⟺  0 ≤ 24m + 1

true for every `m ≥ 0`, and tight at `m = 0` where the two sides differ by `1`.
-/

/-- **The telescoping step, from below.**  The first term of the series already
dominates `1/(12(m+1)+1) − 1/(12(m+2)+1)`. -/
theorem log_stirlingSeq_diff_ge_robbins (m : ℕ) :
    1 / (12 * ((m : ℝ) + 1) + 1) - 1 / (12 * ((m : ℝ) + 2) + 1)
      ≤ Real.log (stirlingSeq (m + 1)) - Real.log (stirlingSeq (m + 2)) := by
  have hm : (0 : ℝ) ≤ (m : ℝ) := Nat.cast_nonneg m
  -- the sum dominates its first term, all terms being nonnegative
  have hfirst := le_hasSum (log_stirlingSeq_diff_hasSum m) 0 (fun j _ => by positivity)
  -- the algebraic content, stated over a real variable so no cast shape matters
  have key : ∀ x : ℝ, 0 ≤ x →
      1 / (12 * (x + 1) + 1) - 1 / (12 * (x + 2) + 1) ≤ 1 / (3 * (2 * x + 3) ^ 2) := by
    intro x hx
    have h1 : (0 : ℝ) < 12 * (x + 1) + 1 := by linarith
    have h2 : (0 : ℝ) < 12 * (x + 2) + 1 := by linarith
    rw [div_sub_div _ _ (ne_of_gt h1) (ne_of_gt h2),
      div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith [hx]
  refine le_trans (key (m : ℝ) hm) (le_trans (le_of_eq ?_) hfirst)
  push_cast
  field_simp
  ring
end MathlibExt
