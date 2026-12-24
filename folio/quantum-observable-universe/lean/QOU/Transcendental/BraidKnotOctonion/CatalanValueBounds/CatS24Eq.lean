import QOU.Transcendental.BraidKnotOctonion.CatalanValueBounds.CatalanEqTsum
import QOU.Transcendental.BraidKnotOctonion.CatalanValueBounds.CatTailLe
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.SpecificLimits.Basic
import QOU.Transcendental.BraidKnotOctonion.ClausenValueBounds.AbsVOL41SubDecimalLt

/-!
# `CatalanValueBounds`, step 5 of 10: `catS24_eq`

Split from `QOU.Transcendental.BraidKnotOctonion.CatalanValueBounds` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 catS24_eq
-/

namespace QOU.Knot
open Real

/-- The 24-term partial sum, exactly: a pure rational (the alternating odd
    inverse squares `1 − 1/9 + 1/25 − … − 1/529`), by the period-4 sine
    pattern `sin(kπ/2) ∈ {1, 0, −1, 0}`. -/
theorem catS24_eq : (∑ i ∈ Finset.range 24, catTerm i)
    = (102476291858462752 / 111983464450883025 : ℝ) := by
  have t1 : Real.sin (π / 2) = 1 := Real.sin_pi_div_two
  have t2 : Real.sin (2 * (π / 2)) = 0 := by
    rw [show 2 * (π / 2) = π by ring, Real.sin_pi]
  have t3 : Real.sin (3 * (π / 2)) = -1 := by
    rw [show 3 * (π / 2) = 2 * π - π / 2 by ring, Real.sin_two_pi_sub, t1]
  have t4 : Real.sin (4 * (π / 2)) = 0 := by
    rw [show 4 * (π / 2) = 2 * π by ring, Real.sin_two_pi]
  have t5 : Real.sin (5 * (π / 2)) = 1 := by
    rw [show 5 * (π / 2) = π / 2 + 2 * π by ring, Real.sin_add_two_pi, t1]
  have t6 : Real.sin (6 * (π / 2)) = 0 := by
    rw [show 6 * (π / 2) = 2 * (π / 2) + 2 * π by ring, Real.sin_add_two_pi, t2]
  have t7 : Real.sin (7 * (π / 2)) = -1 := by
    rw [show 7 * (π / 2) = 3 * (π / 2) + 2 * π by ring, Real.sin_add_two_pi, t3]
  have t8 : Real.sin (8 * (π / 2)) = 0 := by
    rw [show 8 * (π / 2) = 4 * (π / 2) + 2 * π by ring, Real.sin_add_two_pi, t4]
  have t9 : Real.sin (9 * (π / 2)) = 1 := by
    rw [show 9 * (π / 2) = 5 * (π / 2) + 2 * π by ring, Real.sin_add_two_pi, t5]
  have t10 : Real.sin (10 * (π / 2)) = 0 := by
    rw [show 10 * (π / 2) = 6 * (π / 2) + 2 * π by ring, Real.sin_add_two_pi, t6]
  have t11 : Real.sin (11 * (π / 2)) = -1 := by
    rw [show 11 * (π / 2) = 7 * (π / 2) + 2 * π by ring, Real.sin_add_two_pi, t7]
  have t12 : Real.sin (12 * (π / 2)) = 0 := by
    rw [show 12 * (π / 2) = 8 * (π / 2) + 2 * π by ring, Real.sin_add_two_pi, t8]
  have t13 : Real.sin (13 * (π / 2)) = 1 := by
    rw [show 13 * (π / 2) = 9 * (π / 2) + 2 * π by ring, Real.sin_add_two_pi, t9]
  have t14 : Real.sin (14 * (π / 2)) = 0 := by
    rw [show 14 * (π / 2) = 10 * (π / 2) + 2 * π by ring, Real.sin_add_two_pi, t10]
  have t15 : Real.sin (15 * (π / 2)) = -1 := by
    rw [show 15 * (π / 2) = 11 * (π / 2) + 2 * π by ring, Real.sin_add_two_pi, t11]
  have t16 : Real.sin (16 * (π / 2)) = 0 := by
    rw [show 16 * (π / 2) = 12 * (π / 2) + 2 * π by ring, Real.sin_add_two_pi, t12]
  have t17 : Real.sin (17 * (π / 2)) = 1 := by
    rw [show 17 * (π / 2) = 13 * (π / 2) + 2 * π by ring, Real.sin_add_two_pi, t13]
  have t18 : Real.sin (18 * (π / 2)) = 0 := by
    rw [show 18 * (π / 2) = 14 * (π / 2) + 2 * π by ring, Real.sin_add_two_pi, t14]
  have t19 : Real.sin (19 * (π / 2)) = -1 := by
    rw [show 19 * (π / 2) = 15 * (π / 2) + 2 * π by ring, Real.sin_add_two_pi, t15]
  have t20 : Real.sin (20 * (π / 2)) = 0 := by
    rw [show 20 * (π / 2) = 16 * (π / 2) + 2 * π by ring, Real.sin_add_two_pi, t16]
  have t21 : Real.sin (21 * (π / 2)) = 1 := by
    rw [show 21 * (π / 2) = 17 * (π / 2) + 2 * π by ring, Real.sin_add_two_pi, t17]
  have t22 : Real.sin (22 * (π / 2)) = 0 := by
    rw [show 22 * (π / 2) = 18 * (π / 2) + 2 * π by ring, Real.sin_add_two_pi, t18]
  have t23 : Real.sin (23 * (π / 2)) = -1 := by
    rw [show 23 * (π / 2) = 19 * (π / 2) + 2 * π by ring, Real.sin_add_two_pi, t19]
  have t24 : Real.sin (24 * (π / 2)) = 0 := by
    rw [show 24 * (π / 2) = 20 * (π / 2) + 2 * π by ring, Real.sin_add_two_pi, t20]
  simp only [catTerm, Finset.sum_range_succ, Finset.sum_range_zero,
    Nat.cast_ofNat, Nat.cast_zero, Nat.cast_one]
  norm_num
  rw [t2, t3, t4, t5, t6, t7, t8, t9, t10, t11, t12, t13, t14, t15, t16,
    t17, t18, t19, t20, t21, t22, t23, t24]
  norm_num
end QOU.Knot
