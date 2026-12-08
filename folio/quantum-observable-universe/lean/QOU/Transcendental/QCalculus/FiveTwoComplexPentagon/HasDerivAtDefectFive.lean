import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.HasDerivAtDefectFourPrime

/-!
# `FiveTwoComplexPentagon`, step 13 of 43: `hasDerivAt_defectFive`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T3 hasDerivAt_defectFive
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section Defects
variable {y x : ℂ}

theorem hasDerivAt_defectFive (h : PentagonRegular y x) :
    HasDerivAt (defectFive y) 0 x := by
  have hd := h.den_ne_zero
  have hd' : (1 : ℂ) - y * x ≠ 0 := by rwa [mul_comm y x]
  have hy1 := h.one_sub_y_ne_zero
  obtain ⟨-, -, h4, h5⟩ := h
  have L5 := (Complex.hasDerivAt_log h5.1).comp x (hasDerivAt_argFive y hd)
  have L2 := hasDerivAt_clog_one_sub_mul h4.1
  refine ((L5.sub (hasDerivAt_const x (Complex.log (1 - y)))).add L2).congr_deriv ?_
  field_simp
  ring

end Defects
end QOU.QBeta.FiveTwoComplexPentagon
