import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.Interpolation.InterpCNat

/-!
# Interpolation of the partial products: `coloredJones41_eq_sum`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `coloredJones41_eq_sum`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo)
open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift)
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41 coloredJones41_eq_newton_sum newtonLadder lam)
open MathlibExt.FigureEightGrowth

namespace MathlibExt.MurakamiYokota

/-- The colored Jones polynomial as a sum of values of the interpolation. -/
theorem coloredJones41_eq_sum {u : ℂ} {N : ℕ} (hN : 0 < N) (hu : 0 < u.re) :
    coloredJones41 (exp (xiC u / N)) N =
      ∑ k ∈ Finset.range N, interpC u (xiC u / N) (k * (xiC u / N)) := by
  have hh : 0 < (xiC u / N).re := by rw [(xiC_div u N).1]; positivity
  rw [coloredJones41_eq_newton_sum (isUnit_iff_ne_zero.2 (exp_ne_zero _))]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [interpC_nat hu hh, newtonLadder]
  have hl : ∀ j : ℕ, lam (exp (xiC u / N)) j = 2 * cosh (j * (xiC u / N)) := fun j => by
    rw [lam, Ring.inverse_eq_inv', ← Complex.exp_nat_mul, ← Complex.exp_neg, Complex.cosh]; ring
  refine Finset.prod_congr rfl fun j _ => ?_
  have hNN : lam (exp (xiC u / N)) N = 2 * cosh u := by
    have : (N : ℂ) * (xiC u / N) = xiC u := mul_div_cancel₀ _ (by exact_mod_cast hN.ne')
    rw [hl, this, Complex.cosh, Complex.cosh, Complex.exp_neg, Complex.exp_neg, xiC,
      Complex.exp_periodic]
  rw [hNN, hl]; push_cast; rfl

end MathlibExt.MurakamiYokota
