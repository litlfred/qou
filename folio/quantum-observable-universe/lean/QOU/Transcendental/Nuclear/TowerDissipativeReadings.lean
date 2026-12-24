import Mathlib.Analysis.SpecificLimits.Normed
import QOU.Core.TowerDissipativeReadings

/-!
# TowerDissipativeReadings: the archimedean step

The algebraic part of this module lives in `QOU.Core.TowerDissipativeReadings` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `readingB_hasSum`. Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 readingB_hasSum
-/
namespace QOU.Nuclear.TowerDissipativeReadings

theorem readingB_hasSum (x : ℝ) (hx : 0 ≤ x) (hx1 : x < 1) :
    HasSum (fun n : ℕ => (-x) ^ n) (readingB x) := by
  have habs : |(-x)| < 1 := by rw [abs_neg, abs_of_nonneg hx]; exact hx1
  have hg := hasSum_geometric_of_abs_lt_one habs
  have hval : (1 - -x)⁻¹ = readingB x := by
    unfold readingB
    rw [sub_neg_eq_add, Ring.inverse_eq_inv']
  rwa [hval] at hg

end QOU.Nuclear.TowerDissipativeReadings
