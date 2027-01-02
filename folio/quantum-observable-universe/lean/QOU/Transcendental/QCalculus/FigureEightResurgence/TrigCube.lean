import QOU.Transcendental.QCalculus.FigureEightResurgence.Defs
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds

/-!
# Global bounds for sine and cosine

One step of the chain in `FigureEightResurgence.lean`.

Taylor's formula for `|u| ≤ 1`, and the trivial bounds for `|u| ≥ 1`.

Archimedean step: T3 trig_cube
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- Second-order expansions of sine and cosine with one global bound. -/
theorem trig_cube (u : ℝ) : |Real.cos u - 1 + u ^ 2 / 2| ≤ |u| ^ 3 ∧ |u - Real.sin u| ≤ 2 * |u| ^ 3 := by
  have a0 := abs_nonneg u
  have u2 : u ^ 2 = |u| ^ 2 := (sq_abs u).symm
  rcases le_total |u| 1 with h | h
  · have c := Real.cos_bound h
    have s := Real.sin_bound h
    have p : |u| ^ 4 ≤ |u| ^ 3 := pow_le_pow_of_le_one a0 h (by norm_num)
    have p0 : 0 ≤ |u| ^ 3 := by positivity
    constructor
    · rw [show Real.cos u - 1 + u ^ 2 / 2 = Real.cos u - (1 - u ^ 2 / 2) by ring]; linarith
    · have : u - Real.sin u = u ^ 3 / 6 - (Real.sin u - (u - u ^ 3 / 6)) := by ring
      rw [this]
      refine (abs_sub _ _).trans ?_
      rw [abs_div, abs_pow, abs_of_pos (by norm_num : (0 : ℝ) < 6)]
      have p5 : |u| ^ 5 ≤ |u| ^ 3 := pow_le_pow_of_le_one a0 h (by norm_num)
      linarith
  · have p1 : |u| ≤ |u| ^ 3 := le_self_pow₀ h (by norm_num)
    have p2 : |u| ^ 2 ≤ |u| ^ 3 := pow_le_pow_right₀ h (by norm_num)
    have c1 := Real.cos_le_one u
    have c2 := Real.one_sub_sq_div_two_le_cos (x := u)
    constructor
    · rw [abs_le, u2]; rw [u2] at c2
      constructor <;> nlinarith
    · refine (abs_sub _ _).trans ?_
      linarith [Real.abs_sin_le_one u]

end QOU.QCalculus.FigureEightResurgence
