import QOU.Transcendental.Nuclear.FiveTwoExtendIdentification.ExtendEqReCRogersLOfNeg
import QOU.Transcendental.Nuclear.FiveTwoExtendIdentification

/-!
# `FiveTwoExtendIdentification`, step 5 of 9: `re_cRogersL_of_one_lt`

Split from `QOU.Transcendental.Nuclear.FiveTwoExtendIdentification` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 re_cRogersL_of_one_lt
-/

namespace QOU.QBeta.FiveTwoExtendIdentification

open QOU.MathlibExt QOU.Archimedean _root_.DilogReflection _root_.ConstantOffOnePoint FiveTwoRogersExtend

open FiveTwoRogersReflection

/-- `Re` of the analytic Rogers `L` at real `x > 1`. `log x` is real, so it
factors out of the real part; `log(1−x)` contributes only its own real part,
which `Real.log` being even renders as `log(x−1)`. -/
theorem re_cRogersL_of_one_lt {x : ℝ} (hx : 1 < x) :
    (cRogersL ((x : ℝ) : ℂ)).re
      = (cLiTwoExt ((x : ℝ) : ℂ)).re + Real.log x * Real.log (1 - x) / 2 := by
  have hx0 : (0 : ℝ) < x := lt_trans zero_lt_one hx
  have hlogx : Complex.log ((x : ℝ) : ℂ) = ((Real.log x : ℝ) : ℂ) :=
    (Complex.ofReal_log hx0.le).symm
  have hcast : (1 : ℂ) - ((x : ℝ) : ℂ) = (((1 - x : ℝ)) : ℂ) := by push_cast; ring
  have hhalf : ∀ w : ℂ, w / 2 = ((((1 : ℝ) / 2) : ℝ) : ℂ) * w := by
    intro w; push_cast; ring
  rw [cRogersL, Complex.add_re, hlogx, hcast, hhalf, Complex.re_ofReal_mul,
    Complex.re_ofReal_mul, re_log_ofReal]
  ring

end QOU.QBeta.FiveTwoExtendIdentification
