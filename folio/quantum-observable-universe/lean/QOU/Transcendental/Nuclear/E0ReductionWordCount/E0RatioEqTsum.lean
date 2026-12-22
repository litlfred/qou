import QOU.Transcendental.Nuclear.E0ReductionWordCount
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import QOU.Core.E0ReductionWordCount

/-!
# `E0ReductionWordCount`, step 2 of 5: `E0_ratio_eq_tsum`

Split from `QOU.Transcendental.Nuclear.E0ReductionWordCount` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 E0_ratio_eq_tsum
-/


namespace QOU.QBeta.E0Words


section Archimedean


/-- **`E₀/m_e` counts the words that contain a reduction.**
`Σ_{k≥2} q^{-k} = 1/(q(q-1))`. -/
theorem E0_ratio_eq_tsum {q : ℝ} (hq : 1 < q) :
    ∑' k : ℕ, wt q (k + 2) = 1 / (q * (q - 1)) := by
  obtain ⟨h0, h1⟩ := t_bounds hq
  have hq0 : q ≠ 0 := ne_of_gt (lt_trans zero_lt_one hq)
  have hq1 : q - 1 ≠ 0 := sub_ne_zero.mpr (ne_of_gt hq)
  have e : ∀ k : ℕ, wt q (k + 2) = (1 / q) ^ 2 * (1 / q) ^ k := by
    intro k; unfold wt; ring
  rw [tsum_congr e, tsum_mul_left, tsum_geometric_of_lt_one h0 h1]
  field_simp


end Archimedean
end QOU.QBeta.E0Words
