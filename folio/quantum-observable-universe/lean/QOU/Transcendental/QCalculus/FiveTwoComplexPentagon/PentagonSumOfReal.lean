import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.RogersLPentagon

/-!
# `FiveTwoComplexPentagon`, step 23 of 43: `pentagonSum_ofReal`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T3 pentagonSum_ofReal
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section Constant
open _root_.QPochhammer FiveTwoRogersReflection FiveTwoAbelFiveTerm

/-- **The constant, as a number.** On the positive real square the complex
pentagon sum is `π²/2`. -/
theorem pentagonSum_ofReal {x y : ℝ} (hx0 : 0 < x) (hx1 : x < 1)
    (hy0 : 0 < y) (hy1 : y < 1) :
    pentagonSum (y : ℂ) (x : ℂ) = ((Real.pi ^ 2 / 2 : ℝ) : ℂ) := by
  obtain ⟨-, hd, hdlt, h3p, h3lt, h5p, h5lt⟩ := pentagon_args_mem_Ioo hx0 hx1 hy0 hy1
  have cD : (1 : ℂ) - (x : ℂ) * (y : ℂ) = ((1 - x * y : ℝ) : ℂ) := by push_cast; ring
  have c3 : ((1 : ℂ) - (x : ℂ)) / (1 - (x : ℂ) * (y : ℂ))
      = (((1 - x) / (1 - x * y) : ℝ) : ℂ) := by push_cast; ring
  have c5 : ((1 : ℂ) - (y : ℂ)) / (1 - (x : ℂ) * (y : ℂ))
      = (((1 - y) / (1 - x * y) : ℝ) : ℂ) := by push_cast; ring
  unfold pentagonSum
  rw [c3, c5, cD, cRogersL_ofReal hx0 hx1, cRogersL_ofReal hy0 hy1,
    cRogersL_ofReal h3p h3lt, cRogersL_ofReal hd hdlt, cRogersL_ofReal h5p h5lt,
    ← rogersL_pentagon hx0 hx1 hy0 hy1]
  push_cast
  ring

end Constant
end QOU.QBeta.FiveTwoComplexPentagon
