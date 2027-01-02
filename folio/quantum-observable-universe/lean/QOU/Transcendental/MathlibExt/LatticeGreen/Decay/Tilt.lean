import MathlibExt.LatticeWalkFrame
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.Pi
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.Normed.Algebra.Exponential
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt.CoshSubOneLe
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

/-!
# Tilted Fourier coefficients and the heat kernel of a walk

The Fourier coefficients of `exp p`, for a Laurent polynomial `p`, can be read off on every torus
`|z_i| = exp l_i` (`integral_exp_tilt_eq`). For the heat kernel of a symmetric walk on `ℤ^d` this
gives the exponential bound `Walk.abs_heat_le`.
-/

set_option autoImplicit false

open MeasureTheory Real

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)

/-- **The heat kernel is bounded by its value at the origin times an exponential**, for every small
tilt `l`. -/
theorem abs_heat_le [DecidableEq ι] {t : ℝ} (ht : 0 ≤ t) (x : ι → ℤ) (l : ι → ℝ)
    (hl : ∀ y ∈ W.w.support, |dot y l| ≤ 1) :
    |W.heat t x| ≤ exp (t * W.quad l - dot x l) * W.heat t 0 := by
  have hpos : 0 < ((2 * π) ^ Fintype.card ι)⁻¹ := by positivity
  rw [heat_eq, ← integral_exp_tilt_eq l, abs_mul, abs_of_pos hpos, heat, mul_left_comm]
  refine mul_le_mul_of_nonneg_left ?_ hpos.le
  refine (Complex.abs_re_le_norm _).trans ((norm_integral_le_integral_norm _).trans ?_)
  rw [← integral_const_mul]
  refine setIntegral_mono_on ?_ ?_ measurableSet_zone fun θ _ => ?_
  · exact ((((Complex.continuous_exp.comp (continuous_tiltEval l _)).mul
      (by fun_prop)).norm).continuousOn.integrableOn_compact isCompact_zone)
  · exact (Continuous.continuousOn (by fun_prop)).integrableOn_compact isCompact_zone
  rw [norm_mul, Complex.norm_exp, Complex.norm_exp, re_tiltEval_poly, ← exp_add,
    show dot (0 : ι → ℤ) θ = 0 by simp [dot], cos_zero, mul_one, ← exp_add, exp_le_exp]
  have hs : ∑ y ∈ W.w.support, W.w y * (cosh (dot y l) * cos (dot y θ) - 1) ≤
      W.quad l - W.symb θ := by
    rw [quad, symb, ← Finset.sum_sub_distrib]
    refine Finset.sum_le_sum fun y hy => ?_
    rw [← mul_sub]
    refine mul_le_mul_of_nonneg_left ?_ (W.nonneg y)
    have h1 := cosh_sub_one_le (hl y hy)
    have h2 := Real.one_le_cosh (dot y l)
    have h3 := cos_le_one (dot y θ)
    nlinarith
  have := mul_le_mul_of_nonneg_left hs ht
  simp
  linarith

end Walk

end LatticeWalk.Decay
