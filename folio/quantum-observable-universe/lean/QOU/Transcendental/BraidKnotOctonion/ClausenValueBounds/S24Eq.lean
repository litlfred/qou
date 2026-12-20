import QOU.Transcendental.BraidKnotOctonion.ClausenValueBounds.TailLe

/-!
# `ClausenValueBounds`, step 6 of 10: `S24_eq`

Split from `QOU.Transcendental.BraidKnotOctonion.ClausenValueBounds` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Knot

open Real

/-- The 24-term partial sum, exactly: a rational multiple of `√3` by the
    period-6 sine pattern `sin(kπ/3) ∈ {√3/2, √3/2, 0, −√3/2, −√3/2, 0}`. -/
theorem S24_eq : (∑ i ∈ Finset.range 24, cl2Term i)
    = (414173156523019011 / 707846096282124800 : ℝ) * Real.sqrt 3 := by
  have s1 : Real.sin (π / 3) = Real.sqrt 3 / 2 := Real.sin_pi_div_three
  have s2 : Real.sin (2 * (π / 3)) = Real.sqrt 3 / 2 := by
    rw [show 2 * (π / 3) = π - π / 3 by ring, Real.sin_pi_sub, s1]
  have s3 : Real.sin (3 * (π / 3)) = 0 := by
    rw [show 3 * (π / 3) = π by ring, Real.sin_pi]
  have s4 : Real.sin (4 * (π / 3)) = -(Real.sqrt 3 / 2) := by
    rw [show 4 * (π / 3) = 2 * π - 2 * (π / 3) by ring, Real.sin_two_pi_sub, s2]
  have s5 : Real.sin (5 * (π / 3)) = -(Real.sqrt 3 / 2) := by
    rw [show 5 * (π / 3) = 2 * π - π / 3 by ring, Real.sin_two_pi_sub, s1]
  have s6 : Real.sin (6 * (π / 3)) = 0 := by
    rw [show 6 * (π / 3) = 2 * π by ring, Real.sin_two_pi]
  have s7 : Real.sin (7 * (π / 3)) = Real.sqrt 3 / 2 := by
    rw [show 7 * (π / 3) = π / 3 + 2 * π by ring, Real.sin_add_two_pi, s1]
  have s8 : Real.sin (8 * (π / 3)) = Real.sqrt 3 / 2 := by
    rw [show 8 * (π / 3) = 2 * (π / 3) + 2 * π by ring, Real.sin_add_two_pi, s2]
  have s9 : Real.sin (9 * (π / 3)) = 0 := by
    rw [show 9 * (π / 3) = 3 * (π / 3) + 2 * π by ring, Real.sin_add_two_pi, s3]
  have s10 : Real.sin (10 * (π / 3)) = -(Real.sqrt 3 / 2) := by
    rw [show 10 * (π / 3) = 4 * (π / 3) + 2 * π by ring, Real.sin_add_two_pi, s4]
  have s11 : Real.sin (11 * (π / 3)) = -(Real.sqrt 3 / 2) := by
    rw [show 11 * (π / 3) = 5 * (π / 3) + 2 * π by ring, Real.sin_add_two_pi, s5]
  have s12 : Real.sin (12 * (π / 3)) = 0 := by
    rw [show 12 * (π / 3) = 6 * (π / 3) + 2 * π by ring, Real.sin_add_two_pi, s6]
  have s13 : Real.sin (13 * (π / 3)) = Real.sqrt 3 / 2 := by
    rw [show 13 * (π / 3) = 7 * (π / 3) + 2 * π by ring, Real.sin_add_two_pi, s7]
  have s14 : Real.sin (14 * (π / 3)) = Real.sqrt 3 / 2 := by
    rw [show 14 * (π / 3) = 8 * (π / 3) + 2 * π by ring, Real.sin_add_two_pi, s8]
  have s15 : Real.sin (15 * (π / 3)) = 0 := by
    rw [show 15 * (π / 3) = 9 * (π / 3) + 2 * π by ring, Real.sin_add_two_pi, s9]
  have s16 : Real.sin (16 * (π / 3)) = -(Real.sqrt 3 / 2) := by
    rw [show 16 * (π / 3) = 10 * (π / 3) + 2 * π by ring, Real.sin_add_two_pi, s10]
  have s17 : Real.sin (17 * (π / 3)) = -(Real.sqrt 3 / 2) := by
    rw [show 17 * (π / 3) = 11 * (π / 3) + 2 * π by ring, Real.sin_add_two_pi, s11]
  have s18 : Real.sin (18 * (π / 3)) = 0 := by
    rw [show 18 * (π / 3) = 12 * (π / 3) + 2 * π by ring, Real.sin_add_two_pi, s12]
  have s19 : Real.sin (19 * (π / 3)) = Real.sqrt 3 / 2 := by
    rw [show 19 * (π / 3) = 13 * (π / 3) + 2 * π by ring, Real.sin_add_two_pi, s13]
  have s20 : Real.sin (20 * (π / 3)) = Real.sqrt 3 / 2 := by
    rw [show 20 * (π / 3) = 14 * (π / 3) + 2 * π by ring, Real.sin_add_two_pi, s14]
  have s21 : Real.sin (21 * (π / 3)) = 0 := by
    rw [show 21 * (π / 3) = 15 * (π / 3) + 2 * π by ring, Real.sin_add_two_pi, s15]
  have s22 : Real.sin (22 * (π / 3)) = -(Real.sqrt 3 / 2) := by
    rw [show 22 * (π / 3) = 16 * (π / 3) + 2 * π by ring, Real.sin_add_two_pi, s16]
  have s23 : Real.sin (23 * (π / 3)) = -(Real.sqrt 3 / 2) := by
    rw [show 23 * (π / 3) = 17 * (π / 3) + 2 * π by ring, Real.sin_add_two_pi, s17]
  have s24 : Real.sin (24 * (π / 3)) = 0 := by
    rw [show 24 * (π / 3) = 18 * (π / 3) + 2 * π by ring, Real.sin_add_two_pi, s18]
  simp only [cl2Term, Finset.sum_range_succ, Finset.sum_range_zero,
    Nat.cast_ofNat, Nat.cast_zero, Nat.cast_one]
  norm_num
  rw [s2, s3, s4, s5, s6, s7, s8, s9, s10, s11, s12, s13, s14, s15, s16,
    s17, s18, s19, s20, s21, s22, s23, s24]
  field_simp
  ring

end QOU.Knot
