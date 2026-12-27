import QOU.Transcendental.MathlibExt.FigureEightGrowth.Interpolation.InterpZero

/-!
# An interpolation of the partial products: `interp_add`

A step of `Interpolation`.

Archimedean step: T3 interp_add
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift)
open QOU.MathlibExt (cLiTwo cLiTwo_one)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

theorem interp_add {u : ℝ} {h w : ℂ} (hh : 0 < h.re) (hw : 0 ≤ w.re + u) :
    interp u h (w + h) = interp u h w * (2 * cosh u - 2 * cosh (w + h)) := by
  have h0 : h ≠ 0 := by rintro rfl; simp at hh
  have hp := norm_exp_neg_lt hh
  have h1 := qPochInf_eq_mul_shift (exp (w + h - u)) hp
  have e1 : exp (w + h - u) * exp (-h) = exp (w - u) := by rw [← Complex.exp_add]; congr 1; ring
  have h2 := qPochInf_eq_mul_shift (exp (-w - u - h)) hp
  have e2 : exp (-w - u - h) * exp (-h) = exp (-(w + h) - u - h) := by
    rw [← Complex.exp_add]; congr 1; ring
  rw [e1] at h1
  rw [e2] at h2
  have n1 : qPochInf (exp (-w - u - h)) (exp (-h)) ≠ 0 :=
    qPochInf_ne_zero hh (by simp; linarith)
  have n2 : (1 - exp (-w - u - h)) ≠ 0 := left_ne_zero_of_mul (h2 ▸ n1)
  have n3 : qPochInf (exp (-(w + h) - u - h)) (exp (-h)) ≠ 0 := right_ne_zero_of_mul (h2 ▸ n1)
  have e3 : exp (u * (w + h) / h) = exp (u * w / h) * exp u := by
    rw [← Complex.exp_add]; congr 1; field_simp
  have e4 : exp (u : ℂ) * ((1 - exp (w + h - u)) * (1 - exp (-w - u - h))) =
      2 * cosh u - 2 * cosh (w + h) := by
    have a1 : exp (w + h - u) = exp (w + h) * exp (-u) := by rw [← Complex.exp_add]; congr 1
    have a2 : exp (-w - u - h) = exp (-(w + h)) * exp (-u) := by
      rw [← Complex.exp_add]; congr 1; ring
    have a3 : exp (u : ℂ) * exp (-u) = 1 := by rw [← Complex.exp_add]; simp
    have a4 : exp (w + h) * exp (-(w + h)) = 1 := by
      rw [← Complex.exp_add, add_neg_cancel, Complex.exp_zero]
    rw [Complex.cosh, Complex.cosh, a1, a2]
    linear_combination (-exp (w + h) - exp (-(w + h)) + exp (-u)) * a3 +
      exp (u : ℂ) * exp (-u) ^ 2 * a4
  unfold interp
  rw [h1, h2, e3, ← e4]
  by_cases hq : (1 - exp (-u) : ℂ) = 0
  · simp [hq]
  · field_simp

end MathlibExt.FigureEightGrowth
