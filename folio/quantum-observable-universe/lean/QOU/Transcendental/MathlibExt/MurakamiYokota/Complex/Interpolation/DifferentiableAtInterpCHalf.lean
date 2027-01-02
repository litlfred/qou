import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.Interpolation.InterpCHalfEq

/-!
# Interpolation of the partial products: `differentiableAt_interpC_half`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `differentiableAt_interpC_half`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo)
open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift)
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41 coloredJones41_eq_newton_sum newtonLadder lam)
open MathlibExt.FigureEightGrowth

namespace MathlibExt.MurakamiYokota

/-- The factor of the contour integral with the poles `(k + 1/2) ξ/N`. -/
noncomputable def kernelC (u : ℂ) (N : ℕ) (w : ℂ) : ℂ :=
  interpC u (xiC u / N) (w - xiC u / N / 2) * (1 + exp (2 * Real.pi * I * w / (xiC u / N)))⁻¹

theorem differentiableAt_interpC_half {u : ℂ} (hu : 0 < u.re) {N : ℕ} (hN : 0 < N) {w : ℂ}
    (hw : -u.re ≤ w.re) :
    DifferentiableAt ℂ (fun w => interpC u (xiC u / N) (w - xiC u / N / 2)) w := by
  have hh : 0 < (xiC u / N).re := by rw [(xiC_div u N).1]; positivity
  have hq := differentiable_qPochInf (norm_exp_neg_lt hh)
  unfold interpC
  refine DifferentiableAt.div ?_ ?_ ?_
  · refine DifferentiableAt.mul (by fun_prop) ?_
    exact (hq _).comp w (f := fun w => exp (w - xiC u / N / 2 - u)) (by fun_prop)
  · refine DifferentiableAt.mul (by fun_prop) ?_
    exact (hq _).comp w (f := fun w => exp (-(w - xiC u / N / 2) - u - xiC u / N)) (by fun_prop)
  · refine mul_ne_zero (one_sub_exp_neg_ne hu) (qPochInf_ne_zero hh ?_)
    have : (xiC u / N / 2).re = (xiC u / N).re / 2 := by simp
    simp only [Complex.sub_re, Complex.neg_re, this]
    linarith

end MathlibExt.MurakamiYokota
