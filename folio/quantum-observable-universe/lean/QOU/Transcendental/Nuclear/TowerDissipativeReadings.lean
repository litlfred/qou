import Mathlib.Analysis.SpecificLimits.Normed
import QOU.Core.TowerDissipativeReadings

/-!
# TowerDissipativeReadings: the archimedean step

The algebraic part of this module lives in `QOU.Core.TowerDissipativeReadings` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `readingB_hasSum` (kept with it, because their statements or proofs are analytic or use it: `readingA_eq`, `ruled_sub_readingA`, `readingA_add_readingB`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 readingB_hasSum
-/
namespace QOU.Nuclear.TowerDissipativeReadings

theorem readingA_eq (x : ℝ) (hx : 0 ≤ x) : readingA x = (1 + 2 * x) / (1 + x) := by
  unfold readingA
  have h : (1 + x) ≠ 0 := by linarith
  field_simp
  ring

theorem ruled_sub_readingA (x : ℝ) (hx : 0 ≤ x) (hx1 : x < 1) :
    ruled x - readingA x = 2 * x ^ 2 / (1 - x ^ 2) := by
  unfold ruled readingA
  have h1 : (1 - x) ≠ 0 := by linarith
  have h2 : (1 + x) ≠ 0 := by linarith
  have h3 : (1 - x ^ 2) ≠ 0 := by nlinarith
  field_simp
  ring

theorem readingA_add_readingB (x : ℝ) (hx : 0 ≤ x) :
    (readingA x - 1) + (readingB x - 1) = 0 := by
  unfold readingA readingB
  have h : (1 + x) ≠ 0 := by linarith
  field_simp
  ring

theorem readingB_hasSum (x : ℝ) (hx : 0 ≤ x) (hx1 : x < 1) :
    HasSum (fun n : ℕ => (-x) ^ n) (readingB x) := by
  have habs : |(-x)| < 1 := by rw [abs_neg, abs_of_nonneg hx]; exact hx1
  have hg := hasSum_geometric_of_abs_lt_one habs
  have hval : (1 - -x)⁻¹ = readingB x := by
    unfold readingB
    rw [sub_neg_eq_add, one_div]
  rwa [hval] at hg

end QOU.Nuclear.TowerDissipativeReadings
