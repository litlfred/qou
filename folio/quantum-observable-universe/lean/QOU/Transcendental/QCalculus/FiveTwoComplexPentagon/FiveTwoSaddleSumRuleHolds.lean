import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.FiveTwoSumV

/-! Chain step of `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon`: `fiveTwoSaddleSumRule_holds`. Statement and proof unchanged. -/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section Reflection
open FiveTwoRogersReflection

/-- **`FiveTwoSaddleSumRule`, instantiated.**

`FiveTwo.FiveTwoSaddleSumRule` is declared there as a class with no
instance, with the comment "No instance is provided: the statement is open".
Here is the instance, for `Li = cLiTwoExt`, `y = (y₁, y₂, y₃)` the three roots of
the saddle cubic, and `b = (−1, +1, +1)`. -/
theorem fiveTwoSaddleSumRule_holds :
    ∃ (t : ℝ) (a : ℂ), 0 < t ∧ t < 1 ∧ 0 < a.im
      ∧ (t : ℂ) ^ 3 - 2 * (t : ℂ) ^ 2 + 3 * (t : ℂ) - 1 = 0
      ∧ a ^ 3 - 2 * a ^ 2 + 3 * a - 1 = 0
      ∧ ((starRingEnd ℂ) a) ^ 3 - 2 * ((starRingEnd ℂ) a) ^ 2
          + 3 * ((starRingEnd ℂ) a) - 1 = 0
      ∧ FiveTwoSaddleSumRule cLiTwoExt ![a, (starRingEnd ℂ) a, (t : ℂ)] ![-1, 1, 1] := by
  obtain ⟨t, a, h0, h1, him, hct, hca, hcb, hV⟩ := fiveTwo_sum_V
  refine ⟨t, a, h0, h1, him, hct, hca, hcb, ⟨?_⟩⟩
  rw [Fin.sum_univ_three]
  rw [show (![a, (starRingEnd ℂ) a, (t : ℂ)] 0) = a from rfl,
    show (![a, (starRingEnd ℂ) a, (t : ℂ)] 1) = (starRingEnd ℂ) a from rfl,
    show (![a, (starRingEnd ℂ) a, (t : ℂ)] 2) = (t : ℂ) from rfl,
    show (![(-1 : ℂ), 1, 1] 0) = (-1 : ℂ) from rfl,
    show (![(-1 : ℂ), 1, 1] 1) = (1 : ℂ) from rfl,
    show (![(-1 : ℂ), 1, 1] 2) = (1 : ℂ) from rfl, hV]
  simp only [Complex.add_re, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
    Complex.I_re, Complex.I_im, mul_zero, sub_zero, mul_one, add_zero]

end Reflection
end QOU.QBeta.FiveTwoComplexPentagon
