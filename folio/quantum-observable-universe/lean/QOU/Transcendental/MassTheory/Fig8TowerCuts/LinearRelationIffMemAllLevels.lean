import QOU.Transcendental.MassTheory.Fig8TowerCuts.EqVolIffMemAllLevels

/-!
# `Fig8TowerCuts`, step 5 of 7: `linear_relation_iff_mem_all_levels`

Split from `QOU.Transcendental.MassTheory.Fig8TowerCuts` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Fig8TowerCuts.lean`.

Archimedean step: T3 linear_relation_iff_mem_all_levels
-/

namespace QOU.Archimedean.Fig8Motive

open Real Filter QOU.Knot.FigureEightVolume

/-- **A linear relation, on the tower.** -/
theorem linear_relation_iff_mem_all_levels {a b c : ℚ} (hc : c ≠ 0) :
    (a : ℝ) + (b : ℝ) * π + (c : ℝ) * VOL_4_1 = 0 ↔
      ∀ N, 6 ≤ N → levelLo N ≤ -(a : ℝ) / c - ((b : ℝ) / c) * π
        ∧ -(a : ℝ) / c - ((b : ℝ) / c) * π ≤ levelHi N := by
  have hc' : (c : ℝ) ≠ 0 := by exact_mod_cast hc
  rw [← eq_vol_iff_mem_all_levels]
  constructor
  · intro h; field_simp; linear_combination -h
  · intro h; rw [← h]; field_simp; ring

end QOU.Archimedean.Fig8Motive
