import QOU.Transcendental.MathlibExt.FigureEightGrowth.MurakamiTheorem.PhiOfUnique

/-!
# Murakami's theorem for the figure-eight knot: `coloredJones41_eq`

A step of `MurakamiTheorem`.

Archimedean step: T3 coloredJones41_eq
-/

set_option autoImplicit false

open Complex Filter Topology Set Asymptotics
open QOU.MathlibExt (cLiTwo cLiTwoExt cLiTwoExt_eq_cLiTwo invCombo invCombo_eq invDomain)
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41 coloredJones41_eq_newton_sum newtonLadder lam)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

theorem coloredJones41_eq (u : ℝ) {N : ℕ} (hN : 0 < N) (hu : 0 < u) :
    coloredJones41 (exp (xiOf u / N)) N = ∑ k ∈ Finset.range N, interp u (xiOf u / N) (k *
        (xiOf u / N)) := by
  have hh : 0 < (xiOf u / N).re := by rw [step_re]; positivity
  rw [coloredJones41_eq_newton_sum (isUnit_iff_ne_zero.2 (exp_ne_zero _))]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [interp_nat hu hh, newtonLadder]
  have hl : ∀ j : ℕ, lam (exp (xiOf u / N)) j = 2 * cosh (j * (xiOf u / N)) := fun j => by
    rw [lam, Ring.inverse_eq_inv', ← Complex.exp_nat_mul, ← Complex.exp_neg, Complex.cosh]; ring
  refine Finset.prod_congr rfl fun j _ => ?_
  have hNN : lam (exp (xiOf u / N)) N = 2 * cosh u := by
    have : (N : ℂ) * (xiOf u / N) = xiOf u := mul_div_cancel₀ _ (by exact_mod_cast hN.ne')
    rw [hl, this, Complex.cosh, Complex.cosh, Complex.exp_neg, Complex.exp_neg, exp_xiOf,
        Complex.ofReal_exp]
  rw [hNN, hl]; push_cast; rfl

end MathlibExt.FigureEightGrowth
