import QOU.Transcendental.MathlibExt.FigureEightGrowth.MurakamiTheorem.ColoredJones41Eq

/-!
# Murakami's theorem for the figure-eight knot: `half_pow_lower`

A step of `MurakamiTheorem`.

Archimedean step: T3 half_pow_lower
-/

set_option autoImplicit false

open Complex Filter Topology Set Asymptotics
open QOU.MathlibExt (cLiTwo cLiTwoExt cLiTwoExt_eq_cLiTwo invCombo invCombo_eq invDomain)
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41 coloredJones41_eq_newton_sum newtonLadder lam)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

theorem half_pow_lower {z : ℂ} (hz : z.im < 0) :
    0 < (z ^ (1 / 2 : ℂ)).re ∧ (z ^ (1 / 2 : ℂ)).im < 0 := by
  have h0 : z ≠ 0 := by rintro rfl; simp at hz
  have ha := Complex.arg_neg_iff.2 hz
  have hb := Complex.neg_pi_lt_arg z
  rw [Complex.cpow_def_of_ne_zero h0]
  have e1 : (log z * (1 / 2)).im = z.arg / 2 := by
    rw [show (1 / 2 : ℂ) =
        ((1 / 2 : ℝ) : ℂ) by push_cast; rfl, Complex.im_mul_ofReal, Complex.log_im]; ring
  rw [Complex.exp_re, Complex.exp_im, e1]
  exact ⟨mul_pos (Real.exp_pos _) (Real.cos_pos_of_mem_Ioo
      ⟨by linarith, by linarith [Real.pi_pos]⟩),
    mul_neg_of_pos_of_neg (Real.exp_pos _) (Real.sin_neg_of_neg_of_neg_pi_lt (by linarith)
        (by linarith))⟩

end MathlibExt.FigureEightGrowth
