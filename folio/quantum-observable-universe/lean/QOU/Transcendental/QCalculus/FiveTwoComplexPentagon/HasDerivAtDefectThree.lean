import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.HasDerivAtClogOneSubMul

/-!
# `FiveTwoComplexPentagon`, step 10 of 43: `hasDerivAt_defectThree`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T3 hasDerivAt_defectThree
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section Defects
variable {y x : ℂ}

theorem hasDerivAt_defectThree (h : PentagonRegular y x) :
    HasDerivAt (defectThree y) 0 x := by
  have hd := h.den_ne_zero
  have hd' : (1 : ℂ) - y * x ≠ 0 := by rwa [mul_comm y x]
  have hx1 := h.one_sub_ne_zero
  obtain ⟨hx, h3, h4, -⟩ := h
  have L3 := (Complex.hasDerivAt_log h3.1).comp x (hasDerivAt_argThree y hd)
  have L1 := hasDerivAt_clog_one_sub (one_sub_mem_slitPlane_iff.mpr hx.2)
  have L2 := hasDerivAt_clog_one_sub_mul h4.1
  refine ((L3.sub L1).add L2).congr_deriv ?_
  field_simp
  ring

end Defects
end QOU.QBeta.FiveTwoComplexPentagon
