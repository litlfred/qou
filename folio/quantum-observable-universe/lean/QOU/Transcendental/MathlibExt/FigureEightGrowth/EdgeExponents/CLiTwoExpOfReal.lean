import QOU.Transcendental.MathlibExt.FigureEightGrowth.ThetaSide

/-!
# The exponents on the edges: `cLiTwo_exp_ofReal`

A step of `EdgeExponents`.

Archimedean step: T3 cLiTwo_exp_ofReal
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo cLiTwo_one)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

/-- `Re Li₂ (e^t)` for real `t ≤ 0` -/
noncomputable def reLi (t : ℝ) : ℝ := (cLiTwo (exp t)).re

theorem cLiTwo_exp_ofReal (t : ℝ) : cLiTwo (exp t) = (reLi t : ℂ) := by
  have h : (cLiTwo (exp t)).im = 0 := by
    have := cLiTwo_conj (exp t)
    rw [← Complex.exp_conj, Complex.conj_ofReal] at this
    exact Complex.conj_eq_iff_im.1 this.symm
  apply Complex.ext <;> simp [reLi, h]

end MathlibExt.FigureEightGrowth
