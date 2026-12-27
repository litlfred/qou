import QOU.Transcendental.MathlibExt.EisensteinHalf.Tau.ExistsLower

/-!
# A double series over a quadrant: `summable_majorant`

A step of `Tau`.

Archimedean step: T2 summable_majorant
-/

set_option autoImplicit false

open Complex Set Filter Topology

namespace MathlibExt.EisensteinHalf

/-- The majorant. -/
theorem summable_majorant : Summable fun q : ℕ × ℕ => 1 / ((q.1 : ℝ) + 1 + q.2) ^ 3 := by
  have h1 : Summable fun n : ℕ => 1 / ((n : ℝ) + 1) ^ (3 / 2 : ℝ) := by
    have := (summable_nat_add_iff 1).2 (Real.summable_one_div_nat_rpow.2
      (by norm_num : (1 : ℝ) < 3 / 2))
    exact this.congr fun n => by push_cast; rfl
  refine Summable.of_nonneg_of_le (fun q => by positivity) (fun q => ?_)
    (h1.mul_of_nonneg h1 (fun n => by positivity) fun n => by positivity)
  rw [one_div_mul_one_div, ← Real.mul_rpow (by positivity) (by positivity)]
  refine one_div_le_one_div_of_le (by positivity) ?_
  have h2 : ((q.1 : ℝ) + 1 + q.2) ^ 3 = (((q.1 : ℝ) + 1 + q.2) ^ 2) ^ (3 / 2 : ℝ) := by
    rw [← Real.rpow_natCast _ 2, ← Real.rpow_mul (by positivity), ← Real.rpow_natCast _ 3]
    norm_num
  rw [h2]
  refine Real.rpow_le_rpow (by positivity) ?_ (by norm_num)
  have := q.1.cast_nonneg (α := ℝ)
  have := q.2.cast_nonneg (α := ℝ)
  nlinarith

end MathlibExt.EisensteinHalf
