import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.HasDerivAtDefectFive

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `FiveTwoComplexPentagon`, step 14 of 43: `hasDerivAt_defectFive'`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T3 hasDerivAt_defectFive'
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section Defects
variable {y x : ℂ}

theorem hasDerivAt_defectFive' (h : PentagonRegular y x) :
    HasDerivAt (defectFive' y) 0 x := by
  have hd := h.den_ne_zero
  have hd' : (1 : ℂ) - y * x ≠ 0 := by rwa [mul_comm y x]
  have hx1 := h.one_sub_ne_zero
  have hy0 := h.y_ne_zero
  have hy1 := h.one_sub_y_ne_zero
  obtain ⟨hx, -, h4, h5⟩ := h
  have hinner : HasDerivAt (fun w : ℂ => 1 - (1 - y) / (1 - w * y))
      (-((1 - y) * y / (1 - x * y) ^ 2)) x := by
    have h := (hasDerivAt_const x (1 : ℂ)).sub (hasDerivAt_argFive y hd)
    rw [zero_sub] at h
    exact h
  have L5' := (Complex.hasDerivAt_log (one_sub_mem_slitPlane_iff.mpr h5.2)).comp x hinner
  have L1 := hasDerivAt_clog_one_sub (one_sub_mem_slitPlane_iff.mpr hx.2)
  have L2 := hasDerivAt_clog_one_sub_mul h4.1
  refine ((((L5'.sub (hasDerivAt_const x (Complex.log y))).sub L1).add L2)).congr_deriv ?_
  rw [show (1 : ℂ) - (1 - y) / (1 - x * y) = y * (1 - x) / (1 - x * y) by field_simp; ring]
  field_simp
  ring

end Defects

end QOU.QBeta.FiveTwoComplexPentagon
