import QOU.Transcendental.MathlibExt.FigureEightGrowth.ContourSum.DifferentiableQPochInf

/-!
# The sum as a contour integral: `differentiableAt_interp_half`

A step of `ContourSum`.

Archimedean step: T3 differentiableAt_interp_half
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.QPochhammerTheta (qPochInf)

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

theorem differentiableAt_interp_half (hu : 0 < u) {N : ℕ} (hN : 0 < N) {w : ℂ} (hw : -u ≤ w.re) :
    DifferentiableAt ℂ (fun w => interp u (xiOf u / N) (w - xiOf u / N / 2)) w := by
  have hh : 0 < (xiOf u / N).re := by rw [step_re]; positivity
  have hq := differentiable_qPochInf (norm_exp_neg_lt hh)
  unfold interp
  refine DifferentiableAt.div ?_ ?_ ?_
  · refine DifferentiableAt.mul (by fun_prop) ?_
    exact (hq _).comp w (f := fun w => exp (w - xiOf u / N / 2 - u)) (by fun_prop)
  · refine DifferentiableAt.mul (by fun_prop) ?_
    exact (hq _).comp w (f := fun w => exp (-(w - xiOf u / N / 2) - u - xiOf u / N)) (by fun_prop)
  · refine mul_ne_zero (one_sub_exp_ne hu) (qPochInf_ne_zero hh ?_)
    have : (xiOf u / N / 2).re = (xiOf u / N).re / 2 := by simp
    simp only [Complex.sub_re, Complex.neg_re, Complex.ofReal_re, this]
    linarith

end MathlibExt.FigureEightGrowth
