import QOU.Transcendental.MathlibExt.FigureEightGrowth.Interpolation.ExpXiOf

/-!
# An interpolation of the partial products: `qPochInf_ne_zero`

A step of `Interpolation`.

Archimedean step: T3 qPochInf_ne_zero
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift)
open QOU.MathlibExt (cLiTwo cLiTwo_one)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

/-- The interpolation of the partial products `∏ (2 cosh u - 2 cosh (jh))`. -/
noncomputable def interp (u : ℝ) (h w : ℂ) : ℂ :=
  exp (u * w / h) * qPochInf (exp (w - u)) (exp (-h)) /
    ((1 - exp (-u)) * qPochInf (exp (-w - u - h)) (exp (-h)))

theorem qPochInf_ne_zero {h x : ℂ} (hh : 0 < h.re) (hx : x.re ≤ h.re / 2 * -1) :
    qPochInf (exp x) (exp (-h)) ≠ 0 := by
  have e : exp x = exp (x + h / 2) * exp (-(h / 2)) := by rw [← Complex.exp_add]; congr 1; ring
  have hn : ‖exp (x + h / 2)‖ ≤ 1 := by
    rw [norm_exp, Real.exp_le_one_iff]; simp; linarith
  obtain ⟨L, -, hL⟩ := qPochInf_half hh hn
  rw [e, hL]; exact exp_ne_zero _

end MathlibExt.FigureEightGrowth
