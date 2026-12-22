import QOU.Transcendental.Nuclear.E0ReductionWordCount.E0RatioEqTsum
import QOU.Transcendental.Nuclear.E0ReductionWordCount
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import QOU.Core.E0ReductionWordCount

/-!
# `E0ReductionWordCount`, step 3 of 5: `E0_ratio_eq_free_sub_nf`

Split from `QOU.Transcendental.Nuclear.E0ReductionWordCount` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 E0_ratio_eq_free_sub_nf
-/


namespace QOU.QBeta.E0Words


section Archimedean


/-- **Free minus normal forms.** The Hilbert series of all words in one generator,
minus that of the `H₂` normal forms `{1, σ}`, is `E₀/m_e`. -/
theorem E0_ratio_eq_free_sub_nf {q : ℝ} (hq : 1 < q) :
    (∑' k : ℕ, wt q k) - (wt q 0 + wt q 1) = 1 / (q * (q - 1)) := by
  obtain ⟨h0, h1⟩ := t_bounds hq
  have hq0 : q ≠ 0 := ne_of_gt (lt_trans zero_lt_one hq)
  have hq1 : q - 1 ≠ 0 := sub_ne_zero.mpr (ne_of_gt hq)
  unfold wt
  rw [tsum_geometric_of_lt_one h0 h1]
  field_simp
  ring


end Archimedean
end QOU.QBeta.E0Words
