import QOU.Transcendental.Nuclear.FiveTwoExtendIdentification.ExtendEqReCRogersLOfOneLt
import QOU.Transcendental.Nuclear.FiveTwoExtendIdentification

/-!
# `FiveTwoExtendIdentification`, step 7 of 9: `re_cRogersL_of_mem`

Split from `QOU.Transcendental.Nuclear.FiveTwoExtendIdentification` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 re_cRogersL_of_mem
-/

namespace QOU.QBeta.FiveTwoExtendIdentification

open QOU.MathlibExt QOU.Archimedean _root_.DilogReflection _root_.ConstantOffOnePoint FiveTwoRogersExtend

open FiveTwoRogersReflection

/-- On `(0,1)` both logarithms are real, so `Re` passes straight through. -/
theorem re_cRogersL_of_mem {x : ℝ} (h0 : 0 < x) (h1 : x < 1) :
    (cRogersL ((x : ℝ) : ℂ)).re
      = (cLiTwoExt ((x : ℝ) : ℂ)).re + Real.log x * Real.log (1 - x) / 2 := by
  have h1x : (0 : ℝ) < 1 - x := by linarith
  have hlogx : Complex.log ((x : ℝ) : ℂ) = ((Real.log x : ℝ) : ℂ) :=
    (Complex.ofReal_log h0.le).symm
  have hcast : (1 : ℂ) - ((x : ℝ) : ℂ) = (((1 - x : ℝ)) : ℂ) := by push_cast; ring
  have hlog1x : Complex.log ((((1 - x : ℝ)) : ℂ)) = ((Real.log (1 - x) : ℝ) : ℂ) :=
    (Complex.ofReal_log h1x.le).symm
  rw [cRogersL, Complex.add_re, hlogx, hcast, hlog1x]
  norm_cast

end QOU.QBeta.FiveTwoExtendIdentification
