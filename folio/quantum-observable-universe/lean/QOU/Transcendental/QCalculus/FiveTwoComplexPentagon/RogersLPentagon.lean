import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.CRogersLOfReal

/-!
# `FiveTwoComplexPentagon`, step 22 of 43: `rogersL_pentagon`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T3 rogersL_pentagon
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section Constant
open _root_.QPochhammer FiveTwoRogersReflection FiveTwoAbelFiveTerm

/-- **The real pentagon sum is `π²/2`.**

Abel's relation gives the sum over `x, y, xy, x(1−y)/(1−xy), y(1−x)/(1−xy)`;
reflection turns the last three into the pentagon's `1−xy`, `(1−x)/(1−xy)`,
`(1−y)/(1−xy)`, at the cost of `3 · π²/6`. -/
theorem rogersL_pentagon {x y : ℝ} (hx0 : 0 < x) (hx1 : x < 1)
    (hy0 : 0 < y) (hy1 : y < 1) :
    rogersL x + rogersL y + rogersL ((1 - x) / (1 - x * y)) + rogersL (1 - x * y)
      + rogersL ((1 - y) / (1 - x * y)) = Real.pi ^ 2 / 2 := by
  obtain ⟨hxy, hd, -, -, -, -, -⟩ := pentagon_args_mem_Ioo hx0 hx1 hy0 hy1
  have hdne : (1 : ℝ) - x * y ≠ 0 := hd.ne'
  have hdne' : (1 : ℝ) - y * x ≠ 0 := by rwa [mul_comm y x]
  have hb3 : (0 : ℝ) < x * (1 - y) / (1 - x * y) := div_pos (by nlinarith) hd
  have hb3' : x * (1 - y) / (1 - x * y) < 1 := by rw [div_lt_one hd]; nlinarith
  have hb5 : (0 : ℝ) < y * (1 - x) / (1 - x * y) := div_pos (by nlinarith) hd
  have hb5' : y * (1 - x) / (1 - x * y) < 1 := by rw [div_lt_one hd]; nlinarith
  have r3 := rogersL_one_sub hb3 hb3'
  have r5 := rogersL_one_sub hb5 hb5'
  have r4 := rogersL_one_sub (mul_pos hx0 hy0) hxy
  rw [show (1 : ℝ) - x * (1 - y) / (1 - x * y) = (1 - x) / (1 - x * y) by
    field_simp; ring] at r3
  rw [show (1 : ℝ) - y * (1 - x) / (1 - x * y) = (1 - y) / (1 - x * y) by
    field_simp; ring] at r5
  have hab := rogersL_fiveTerm hx0 hx1 hy0 hy1
  linarith [hab, r3, r4, r5]

end Constant
end QOU.QBeta.FiveTwoComplexPentagon
