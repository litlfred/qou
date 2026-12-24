import QOU.Transcendental.Nuclear.E0ReductionWordCount.E0RatioEqFreeSubNf
import QOU.Transcendental.Nuclear.E0ReductionWordCount
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import QOU.Core.E0ReductionWordCount

/-!
# `E0ReductionWordCount`, step 4 of 5: `leadingIdealPowers_sum`

Split from `QOU.Transcendental.Nuclear.E0ReductionWordCount` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 leadingIdealPowers_sum
-/


namespace QOU.QBeta.E0Words


section Archimedean


/-- **The ideal-powers grading.** Summing the Hilbert series of `(σ^{2n})`,
`t^{2n}/(1-t)`, over `n ≥ 1` gives `E₀/m_e · 1/(1 - q⁻²)`. -/
theorem leadingIdealPowers_sum {q : ℝ} (hq : 1 < q) :
    ∑' n : ℕ, (1 / q) ^ (2 * (n + 1)) / (1 - 1 / q)
      = 1 / (q * (q - 1)) * (1 - (1 / q) ^ 2)⁻¹ := by
  obtain ⟨h0, h1⟩ := t_bounds hq
  have hq0 : q ≠ 0 := ne_of_gt (lt_trans zero_lt_one hq)
  have hq1 : q - 1 ≠ 0 := sub_ne_zero.mpr (ne_of_gt hq)
  have ht2 : 0 ≤ (1 / q) ^ 2 := sq_nonneg _
  have ht2' : (1 / q) ^ 2 < 1 := by nlinarith
  have hne : 1 - 1 / q ≠ 0 := by linarith
  have e : ∀ n : ℕ, (1 / q) ^ (2 * (n + 1)) / (1 - 1 / q)
      = ((1 / q) ^ 2 / (1 - 1 / q)) * ((1 / q) ^ 2) ^ n := by
    intro n
    rw [← pow_mul, show 2 * (n + 1) = 2 + 2 * n by ring, pow_add]
    ring
  rw [tsum_congr e, tsum_mul_left, tsum_geometric_of_lt_one ht2 ht2']
  field_simp


end Archimedean
end QOU.QBeta.E0Words
