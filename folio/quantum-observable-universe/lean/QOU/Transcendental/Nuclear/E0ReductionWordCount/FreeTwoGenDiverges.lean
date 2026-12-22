import QOU.Transcendental.Nuclear.E0ReductionWordCount.LeadingIdealPowersSum
import QOU.Transcendental.Nuclear.E0ReductionWordCount
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import QOU.Core.E0ReductionWordCount

/-!
# `E0ReductionWordCount`, step 5 of 5: `free_two_gen_diverges`

Split from `QOU.Transcendental.Nuclear.E0ReductionWordCount` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 free_two_gen_diverges
-/


namespace QOU.QBeta.E0Words


section Archimedean


/-- **The two-generator free series diverges at the substrate.** For `1 < q ≤ 2`
the ratio `2t = 2/q ≥ 1`, so `Σ (2t)^k` is not summable: the counting reading does
not extend to `H₃` as stated. -/
theorem free_two_gen_diverges {q : ℝ} (hq : 1 < q) (hq2 : q ≤ 2) :
    ¬ Summable (fun k : ℕ => (2 / q) ^ k) := by
  have hq0 : (0:ℝ) < q := lt_trans zero_lt_one hq
  have h1 : 1 ≤ 2 / q := by rw [le_div_iff₀ hq0]; linarith
  rw [summable_geometric_iff_norm_lt_one]
  rw [Real.norm_eq_abs, abs_of_nonneg (by linarith)]
  linarith


end Archimedean
end QOU.QBeta.E0Words
