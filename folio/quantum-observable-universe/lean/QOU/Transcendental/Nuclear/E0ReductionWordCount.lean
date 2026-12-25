import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import QOU.Core.E0ReductionWordCount

/-!
# E0ReductionWordCount: the archimedean step

The algebraic part of this module lives in `QOU.Core.E0ReductionWordCount` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `cq_eq_tsum` (kept with it, because their statements or proofs are analytic or use it: `t_bounds`, `E0_ratio_eq_tsum`, `E0_ratio_eq_free_sub_nf`, `leadingIdealPowers_sum`, `free_two_gen_diverges`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 cq_eq_tsum

Archimedean step: T3 `cq_eq_tsum`. The remaining 4 statement(s) of this file are one per module in the `E0ReductionWordCount/` chain; import `QOU.Transcendental.Nuclear.E0ReductionWordCount.FreeTwoGenDiverges` for all of them.

-/
namespace QOU.QBeta.E0Words

section Archimedean

lemma t_bounds {q : ℝ} (hq : 1 < q) : 0 ≤ 1 / q ∧ 1 / q < 1 := by
  have hq0 : (0:ℝ) < q := lt_trans zero_lt_one hq
  exact ⟨le_of_lt (by positivity), (div_lt_one hq0).mpr hq⟩

/-- **`c_q` counts the non-empty words.** `Σ_{k≥1} q^{-k} = 1/(q-1)`. -/
theorem cq_eq_tsum {q : ℝ} (hq : 1 < q) :
    ∑' k : ℕ, wt q (k + 1) = 1 / (q - 1) := by
  obtain ⟨h0, h1⟩ := t_bounds hq
  have hq0 : q ≠ 0 := ne_of_gt (lt_trans zero_lt_one hq)
  have hq1 : q - 1 ≠ 0 := sub_ne_zero.mpr (ne_of_gt hq)
  have e : ∀ k : ℕ, wt q (k + 1) = (1 / q) * (1 / q) ^ k := by
    intro k; unfold wt; ring
  rw [tsum_congr e, tsum_mul_left, tsum_geometric_of_lt_one h0 h1]
  field_simp


end Archimedean
end QOU.QBeta.E0Words
