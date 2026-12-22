import QOU.Transcendental.Nuclear.FiveTwoExtendIdentification.ReCRogersLOfNeg
import QOU.Transcendental.Nuclear.FiveTwoExtendIdentification

/-!
# `FiveTwoExtendIdentification`, step 4 of 9: `extend_eq_re_cRogersL_of_neg`

Split from `QOU.Transcendental.Nuclear.FiveTwoExtendIdentification` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 extend_eq_re_cRogersL_of_neg
-/

namespace QOU.QBeta.FiveTwoExtendIdentification

open QOU.MathlibExt QOU.Archimedean _root_.DilogReflection _root_.ConstantOffOnePoint FiveTwoRogersExtend

open FiveTwoRogersReflection

/-- **`extend` IS `Re` of the analytic Rogers `L`, on `x < 0`.**

The corpus's piecewise extension and the analytic function agree on the whole
negative axis. Landen (`landenCombo_ofReal_eq_zero`) is the only analytic input;
everything else is log bookkeeping. -/
theorem extend_eq_re_cRogersL_of_neg {x : ℝ} (hx : x < 0) :
    extend (Real.pi ^ 2 / 6) rogersL x = (cRogersL (x : ℂ)).re := by
  obtain ⟨hu0, hu1⟩ := landenArg_mem_Ioo hx
  set u : ℝ := x / (x - 1) with hu
  have h1x : (0 : ℝ) < 1 - x := by linarith
  have hnegx : (0 : ℝ) < -x := by linarith
  -- the two log identities
  have hlog1u : Real.log (1 - u) = -Real.log (1 - x) := by
    have hl := one_sub_landenArg x (isUnit_iff_ne_zero.mpr (by linarith : x - 1 ≠ 0))
      (isUnit_iff_ne_zero.mpr (by linarith : (1 : ℝ) - x ≠ 0))
    simp only [Ring.inverse_eq_inv', ← div_eq_mul_inv] at hl
    rw [hu, hl, Real.log_inv]
  have hlogu : Real.log u = Real.log (-x) - Real.log (1 - x) := by
    have hl := landenArg_eq x (isUnit_iff_ne_zero.mpr (by linarith : x - 1 ≠ 0))
      (isUnit_iff_ne_zero.mpr (by linarith : (1 : ℝ) - x ≠ 0))
    simp only [Ring.inverse_eq_inv', ← div_eq_mul_inv] at hl
    rw [hu, hl, Real.log_div (by linarith) (by linarith)]
  -- Landen, with real parts taken
  have hlanden := landenCombo_ofReal_eq_zero hx
  rw [landenCombo] at hlanden
  have hcast : (x : ℂ) / ((x : ℂ) - 1) = (u : ℂ) := by
    rw [hu]; push_cast; ring
  rw [hcast] at hlanden
  have hre := congrArg Complex.re hlanden
  simp only [Complex.add_re, Complex.zero_re] at hre
  -- `log (1 - x)` is real, so its square contributes only its real part
  have hcast1 : (1 : ℂ) - (x : ℂ) = (((1 - x : ℝ)) : ℂ) := by push_cast; ring
  have hsq : (Complex.log (1 - (x : ℂ)) ^ 2 / 2).re = Real.log (1 - x) ^ 2 / 2 := by
    rw [hcast1, ← Complex.ofReal_log h1x.le]
    norm_cast
  rw [hsq, ← liTwo_eq_re_cLiTwoExt hu0 hu1] at hre
  -- assemble: linear in the atoms `LiTwo u`, `(cLiTwoExt x).re`,
  -- `log(1−x)²` and `log(−x)·log(1−x)`, so `linear_combination` closes it
  rw [extend_of_neg _ _ hx, ← hu, rogersL, hlogu, hlog1u, re_cRogersL_of_neg hx]
  linear_combination -hre

end QOU.QBeta.FiveTwoExtendIdentification
