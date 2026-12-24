import QOU.Transcendental.MassTheory.Fig8TowerCuts.LinearRelationIffMemAllLevels

/-!
# `Fig8TowerCuts`, step 6 of 7: `not_linear_relation_iff_refuted_at_level`

Split from `QOU.Transcendental.MassTheory.Fig8TowerCuts` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Fig8TowerCuts.lean`.

Archimedean step: T3 not_linear_relation_iff_refuted_at_level
-/

namespace QOU.Archimedean.Fig8Motive

open Real Filter QOU.Knot.FigureEightVolume

/-- **A failed relation is refuted at a finite level.** -/
theorem not_linear_relation_iff_refuted_at_level {a b c : ℚ} (hc : c ≠ 0) :
    (a : ℝ) + (b : ℝ) * π + (c : ℝ) * VOL_4_1 ≠ 0 ↔
      ∃ N, 6 ≤ N ∧ ¬ (levelLo N ≤ -(a : ℝ) / c - ((b : ℝ) / c) * π
        ∧ -(a : ℝ) / c - ((b : ℝ) / c) * π ≤ levelHi N) := by
  rw [Ne, linear_relation_iff_mem_all_levels hc]
  push_neg
  rfl

end QOU.Archimedean.Fig8Motive
