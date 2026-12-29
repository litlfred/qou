import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.HasDerivAtDefectThree

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `FiveTwoComplexPentagon`, step 11 of 43: `hasDerivAt_defectThree'`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T3 hasDerivAt_defectThree'
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section Defects
variable {y x : ℂ}

theorem hasDerivAt_defectThree' (h : PentagonRegular y x) :
    HasDerivAt (defectThree' y) 0 x := by
  have hd := h.den_ne_zero
  have hd' : (1 : ℂ) - y * x ≠ 0 := by rwa [mul_comm y x]
  have hx0 := h.ne_zero
  have hx1 := h.one_sub_ne_zero
  have hy1 := h.one_sub_y_ne_zero
  obtain ⟨hx, h3, h4, -⟩ := h
  have hinner : HasDerivAt (fun w : ℂ => 1 - (1 - w) / (1 - w * y))
      (-((y - 1) / (1 - x * y) ^ 2)) x := by
    have h := (hasDerivAt_const x (1 : ℂ)).sub (hasDerivAt_argThree y hd)
    rw [zero_sub] at h
    exact h
  have L3' := (Complex.hasDerivAt_log (one_sub_mem_slitPlane_iff.mpr h3.2)).comp x hinner
  have L0 := Complex.hasDerivAt_log hx.1
  have L2 := hasDerivAt_clog_one_sub_mul h4.1
  refine (((L3'.sub L0).sub (hasDerivAt_const x (Complex.log (1 - y)))).add L2).congr_deriv ?_
  rw [show (1 : ℂ) - (1 - x) / (1 - x * y) = x * (1 - y) / (1 - x * y) by field_simp; ring]
  field_simp
  ring

end Defects
end QOU.QBeta.FiveTwoComplexPentagon
