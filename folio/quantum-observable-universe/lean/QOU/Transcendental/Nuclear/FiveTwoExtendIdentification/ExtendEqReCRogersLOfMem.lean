import QOU.Transcendental.Nuclear.FiveTwoExtendIdentification.ReCRogersLOfMem
import QOU.Transcendental.Nuclear.FiveTwoExtendIdentification

/-!
# `FiveTwoExtendIdentification`, step 8 of 9: `extend_eq_re_cRogersL_of_mem`

Split from `QOU.Transcendental.Nuclear.FiveTwoExtendIdentification` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 extend_eq_re_cRogersL_of_mem
-/

namespace QOU.QBeta.FiveTwoExtendIdentification

open QOU.MathlibExt QOU.Archimedean _root_.DilogReflection _root_.ConstantOffOnePoint FiveTwoRogersExtend

open FiveTwoRogersReflection

/-- **`extend` IS `Re` of the analytic Rogers `L` on `(0,1)`** — where `extend`
is the identity and the series converges, so nothing analytic is needed. -/
theorem extend_eq_re_cRogersL_of_mem {x : ℝ} (h0 : 0 < x) (h1 : x < 1) :
    extend (Real.pi ^ 2 / 6) rogersL x = (cRogersL ((x : ℝ) : ℂ)).re := by
  rw [extend_of_mem _ _ h0.le h1.le, rogersL, re_cRogersL_of_mem h0 h1,
    liTwo_eq_re_cLiTwoExt h0 h1]

end QOU.QBeta.FiveTwoExtendIdentification
