import QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut.AbsImLogOfRealLe

/-!
# `ComplexDilogarithmOnCut`, step 4 of 26: `arg_one_sub_mul_ofReal`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexDilogarithmOnCut.lean`.

Archimedean step: T3 arg_one_sub_mul_ofReal
-/

namespace QOU.MathlibExt
open _root_.MathlibExt

open Complex

/-- `arg (1 − x·t)` for real `x, t` is an explicit two-valued step function. -/
theorem arg_one_sub_mul_ofReal (x t : ℝ) :
    Complex.arg (((1 - x * t : ℝ)) : ℂ) = if 1 - x * t < 0 then Real.pi else 0 := by
  by_cases h : 1 - x * t < 0
  · rw [if_pos h, Complex.arg_ofReal_of_neg h]
  · rw [if_neg h, Complex.arg_ofReal_of_nonneg (not_lt.mp h)]

end QOU.MathlibExt
