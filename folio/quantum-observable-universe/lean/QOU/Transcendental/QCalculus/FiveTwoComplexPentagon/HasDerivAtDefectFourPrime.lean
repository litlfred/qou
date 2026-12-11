import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.HasDerivAtDefectThreePrime

/-!
# `FiveTwoComplexPentagon`, step 12 of 43: `hasDerivAt_defectFour'`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T3 hasDerivAt_defectFour'
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section Defects
variable {y x : ℂ}

theorem hasDerivAt_defectFour' (h : PentagonRegular y x) :
    HasDerivAt (defectFour' y) 0 x := by
  have hx0 := h.ne_zero
  have hy0 := h.y_ne_zero
  obtain ⟨hx, -, h4, -⟩ := h
  have hinner : HasDerivAt (fun w : ℂ => 1 - (1 - w * y)) y x :=
    ((hasDerivAt_const x (1 : ℂ)).sub (hasDerivAt_argFour y x)).congr_deriv (by ring)
  have L4' := (Complex.hasDerivAt_log (one_sub_mem_slitPlane_iff.mpr h4.2)).comp x hinner
  have L0 := Complex.hasDerivAt_log hx.1
  refine ((L4'.sub L0).sub (hasDerivAt_const x (Complex.log y))).congr_deriv ?_
  rw [show (1 : ℂ) - (1 - x * y) = x * y by ring]
  field_simp
  ring

end Defects
end QOU.QBeta.FiveTwoComplexPentagon
