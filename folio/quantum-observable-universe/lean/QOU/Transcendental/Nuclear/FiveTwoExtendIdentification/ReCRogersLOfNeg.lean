import QOU.Transcendental.Nuclear.FiveTwoExtendIdentification.ReLogMulLogOneSub
import QOU.Transcendental.Nuclear.FiveTwoExtendIdentification

/-!
# `FiveTwoExtendIdentification`, step 3 of 9: `re_cRogersL_of_neg`

Split from `QOU.Transcendental.Nuclear.FiveTwoExtendIdentification` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 re_cRogersL_of_neg
-/

namespace QOU.QBeta.FiveTwoExtendIdentification

open QOU.MathlibExt QOU.Archimedean _root_.DilogReflection _root_.ConstantOffOnePoint FiveTwoRogersExtend

open FiveTwoRogersReflection

/-- `Re` of the analytic Rogers `L` at a negative real, in real terms. -/
theorem re_cRogersL_of_neg {x : ℝ} (hx : x < 0) :
    (cRogersL (x : ℂ)).re
      = (cLiTwoExt (x : ℂ)).re + Real.log (-x) * Real.log (1 - x) / 2 := by
  have hhalf : ∀ w : ℂ, w / 2 = ((((1 : ℝ) / 2) : ℝ) : ℂ) * w := by
    intro w; push_cast; ring
  rw [cRogersL, Complex.add_re, hhalf, Complex.re_ofReal_mul,
    re_log_mul_log_one_sub hx]
  ring

end QOU.QBeta.FiveTwoExtendIdentification
