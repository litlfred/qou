/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.Meromorphic.Order

/-!
# The principal square root has positive real part off the negative axis

Archimedean step: T3 `sqrtBranch_re_pos`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

/-- The principal square root has positive real part off the negative axis. -/
theorem sqrtBranch_re_pos {τ : ℂ} (h : τ ∈ slitPlane) : 0 < (sqrtBranch τ).re := by
  rw [show sqrtBranch τ = exp (log τ / 2) by
    unfold sqrtBranch; rw [cpow_def_of_ne_zero (slitPlane_ne_zero h)]; congr 1; ring, exp_re]
  have h1 : (log τ / 2).im = arg τ / 2 := by
    rw [show log τ / 2 = log τ * ((1/2 : ℝ) : ℂ) by push_cast; ring, im_mul_ofReal, log_im]; ring
  rw [h1]
  have h2 := neg_pi_lt_arg τ
  have h3 := (arg_le_pi τ).lt_of_ne (mem_slitPlane_iff_arg.1 h).1
  exact mul_pos (Real.exp_pos _) (Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩)

end Complex.Faddeev
