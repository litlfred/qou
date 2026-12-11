import BraidKnotOctonion.IcosahedralCharacterGoldenRatio
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# Archimedean Specialisation of `IcosahedralCharacterGoldenRatio`

Proves the trigonometric evaluation `1 + 2 cos(2π/5) = (1 + √5) / 2` over `ℝ`
from `Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic`.
-/

namespace QOU.Transcendental.BraidKnotOctonion.IcosahedralCharacterGoldenRatioReal

open Real

/-- Trigonometric golden-ratio identity `1 + 2 cos(2π / 5) = (1 + √5) / 2`. -/
theorem icosahedral_ell1_fivefold_char_eq_golden_real :
    1 + 2 * Real.cos (2 * π / 5) = (1 + Real.sqrt 5) / 2 := by
  have h2 : (2 : ℝ) * π / 5 = 2 * (π / 5) := by ring
  rw [h2, Real.cos_two_mul, Real.cos_pi_div_five]
  have h5 : Real.sqrt 5 ^ 2 = 5 := Real.sq_sqrt (by norm_num)
  linear_combination (1 / 4 : ℝ) * h5

end QOU.Transcendental.BraidKnotOctonion.IcosahedralCharacterGoldenRatioReal
