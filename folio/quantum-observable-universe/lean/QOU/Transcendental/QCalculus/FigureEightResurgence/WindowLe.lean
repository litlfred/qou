import QOU.Transcendental.QCalculus.FigureEightResurgence.OneSubDivSinh

/-!
# The cosine factor on the window

One step of the chain in `FigureEightResurgence.lean`.

`1 − cos u ≥ u²/5` for `|u| ≤ 1`, and `r/sinh r ≥ 1/2` for `0 < r ≤ 1`.

Archimedean step: T3 window_le
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- On the window the cosine factor of the integrand is bounded below. -/
theorem window_le {τ s ω m : ℝ} (hτ : 0 < τ) (hτ1 : τ ≤ 1) (hs : 0 < s) (hs1 : s ≤ 1) (hsm : s ≤ m)
    (hm : |ω| * m ≤ 1) : ω ^ 2 / (30 * τ) ≤
      Real.sinh (2 / 3 * s) / (s * Real.sinh (τ * s) * Real.sinh s) * (1 - Real.cos (ω * s)) := by
  have S := Real.sinh_pos_iff.2 hs
  have T := Real.sinh_pos_iff.2 (mul_pos hτ hs)
  have a1 := (one_sub_div_sinh hs).2
  have a2 := (one_sub_div_sinh (mul_pos hτ hs)).2
  have ts : τ * s ≤ 1 := by nlinarith
  have b1 : 1 / 2 ≤ s / Real.sinh s := by nlinarith
  have b2 : 1 / 2 ≤ τ * s / Real.sinh (τ * s) := by nlinarith [mul_pos hτ hs]
  have b3 : 2 / 3 * s ≤ Real.sinh (2 / 3 * s) := Real.self_le_sinh_iff.2 (by positivity)
  have pw : 1 / (6 * τ * s ^ 2) ≤ Real.sinh (2 / 3 * s) / (s * Real.sinh (τ * s) * Real.sinh s) := by
    calc _ = 2 / 3 * (1 / 2) * (1 / 2) / (τ * s ^ 2) := by field_simp; norm_num
      _ ≤ 2 / 3 * (s / Real.sinh s) * (τ * s / Real.sinh (τ * s)) / (τ * s ^ 2) := by gcongr
      _ = 2 / 3 * s / (s * Real.sinh (τ * s) * Real.sinh s) := by field_simp
      _ ≤ _ := by gcongr
  have ab : |ω * s| ≤ 1 := by
    rw [abs_mul, abs_of_pos hs]
    exact (mul_le_mul_of_nonneg_left hsm (abs_nonneg _)).trans hm
  have q := (abs_le.1 (Real.cos_bound ab)).2
  have q2 : |ω * s| ^ 4 ≤ (ω * s) ^ 2 := by
    rw [← sq_abs (ω * s)]; exact pow_le_pow_of_le_one (abs_nonneg _) ab (by norm_num)
  have q3 : 1 / 5 * (ω * s) ^ 2 ≤ 1 - Real.cos (ω * s) := by linarith [sq_nonneg (ω * s)]
  calc _ = 1 / (6 * τ * s ^ 2) * (1 / 5 * (ω * s) ^ 2) := by field_simp; ring
    _ ≤ _ := by gcongr

end QOU.QCalculus.FigureEightResurgence
