import QOU.Transcendental.Nuclear.FiveTwoExtendIdentification.ReCRogersLOfOneLt
import QOU.Transcendental.Nuclear.FiveTwoExtendIdentification

/-!
# `FiveTwoExtendIdentification`, step 6 of 9: `extend_eq_re_cRogersL_of_one_lt`

Split from `QOU.Transcendental.Nuclear.FiveTwoExtendIdentification` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 extend_eq_re_cRogersL_of_one_lt
-/

namespace QOU.QBeta.FiveTwoExtendIdentification

open QOU.MathlibExt QOU.Archimedean _root_.DilogReflection _root_.ConstantOffOnePoint FiveTwoRogersExtend

open FiveTwoRogersReflection

/-- **`extend` IS `Re` of the analytic Rogers `L` on `x > 1`.**

The last of the three regimes. `re_inversion_identity` is the only analytic
input; the rest is the same log bookkeeping as the `x < 0` case. -/
theorem extend_eq_re_cRogersL_of_one_lt {x : ℝ} (hx : 1 < x) :
    extend (Real.pi ^ 2 / 6) rogersL x = (cRogersL ((x : ℝ) : ℂ)).re := by
  have hx0 : (0 : ℝ) < x := lt_trans zero_lt_one hx
  have hxne : x ≠ 0 := ne_of_gt hx0
  have hinv0 : (0 : ℝ) < 1 / x := by positivity
  have hinv1 : 1 / x < 1 := by rw [div_lt_one hx0]; exact hx
  have hx1 : (0 : ℝ) < x - 1 := by linarith
  -- the inversion identity, with `Re cLiTwoExt(1/x)` recognised as `LiTwo (1/x)`
  have hid := QOU.MathlibExt.re_inversion_identity (le_of_lt hx)
  rw [← liTwo_eq_re_cLiTwoExt hinv0 hinv1] at hid
  -- log bookkeeping
  have hloginv : Real.log (1 / x) = -Real.log x := by
    rw [one_div, Real.log_inv]
  have hlog1inv : Real.log (1 - 1 / x) = Real.log (x - 1) - Real.log x := by
    have h : (1 : ℝ) - 1 / x = (x - 1) / x := by field_simp
    rw [h, Real.log_div (ne_of_gt hx1) hxne]
  have hlog1x : Real.log (1 - x) = Real.log (x - 1) := by
    rw [← Real.log_neg_eq_log]; congr 1; ring
  -- assemble
  rw [extend_of_one_lt _ _ hx, rogersL, hloginv, hlog1inv,
    re_cRogersL_of_one_lt hx, hlog1x]
  linear_combination -hid

end QOU.QBeta.FiveTwoExtendIdentification
