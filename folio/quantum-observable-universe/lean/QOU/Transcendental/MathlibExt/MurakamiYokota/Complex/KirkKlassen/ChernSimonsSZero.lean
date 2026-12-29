/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.QCalculus.CLiTwoClosedDisc
import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.Clausen.ImCLiTwoExp
import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.ChernSimons.SumDilog
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume.VOL41EqVolFigure8
import QOU.Transcendental.MathlibExt.FigureEightGrowth.GrowthFunction.CLiTwoConj

/-!
# The value of `S` at the complete structure

Archimedean step: T3 `chernSimonsS_zero`
-/

set_option autoImplicit false

open Complex QOU.MathlibExt MathlibExt.FigureEightGrowth
open scoped ComplexConjugate

namespace MathlibExt.MurakamiYokota

/-- `S(0) = i Vol(4₁)`. -/
theorem chernSimonsS_zero : chernSimonsS 0 = I * QOU.Knot.FigureEightVolume.VOL_4_1 := by
  have hc : ∀ t : ℝ, Real.cos t = 1 / 2 → cLiTwoExt (exp (t * I)) = cLiTwo (exp (t * I)) :=
    fun t ht => (QOU.MathlibExt.cLiTwo_eq_cLiTwoExt_of_norm_le_one
      (by rw [Complex.norm_exp_ofReal_mul_I])
      fun h1 => by
        have := congrArg re h1
        rw [Complex.exp_ofReal_mul_I_re, ht, Complex.one_re] at this
        norm_num at this).symm
  have e1 : exp (0 - phiC 0) = exp ((Real.pi / 3 : ℝ) * I) := by rw [phiC_zero]; simp
  have e2 : exp (0 + phiC 0) = exp ((-(Real.pi / 3) : ℝ) * I) := by rw [phiC_zero]; simp
  have e3 : exp ((-(Real.pi / 3) : ℝ) * I) = conj (exp ((Real.pi / 3 : ℝ) * I)) := by
    rw [← exp_conj, map_mul, conj_ofReal, conj_I]; push_cast; ring_nf
  rw [chernSimonsS, e1, e2, hc _ (by rw [Real.cos_pi_div_three]),
    hc _ (by rw [Real.cos_neg, Real.cos_pi_div_three]), e3, cLiTwo_conj, zero_mul, sub_zero,
    Complex.sub_conj, im_cLiTwo_exp, QOU.Knot.FigureEightVolume.VOL_4_1]
  push_cast
  ring

end MathlibExt.MurakamiYokota
