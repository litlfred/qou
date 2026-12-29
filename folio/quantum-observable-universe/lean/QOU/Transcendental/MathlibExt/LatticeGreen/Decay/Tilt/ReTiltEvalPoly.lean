import MathlibExt.LatticeWalkFrame
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.Pi
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.Normed.Algebra.Exponential
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt.TiltEvalPoly

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt`: `re_tiltEval_poly`. -/

set_option autoImplicit false

open MeasureTheory Real

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)

theorem re_tiltEval_poly (t : ℝ) (l θ : ι → ℝ) : (tiltEval l θ (W.poly t)).re =
    t * ∑ y ∈ W.w.support, W.w y * (cosh (dot y l) * cos (dot y θ) - 1) := by
  have h : ∑ y ∈ W.w.support, W.w y * (exp (dot y l) * cos (dot y θ) - 1) =
      ∑ y ∈ W.w.support, W.w y * (cosh (dot y l) * cos (dot y θ) - 1) := by
    have h1 := W.sum_neg fun y => W.w y * (exp (dot y l) * cos (dot y θ) - 1)
    simp only [W.symm, dot_neg, cos_neg] at h1
    have h2 : ∑ y ∈ W.w.support, W.w y * (cosh (dot y l) * cos (dot y θ) - 1) =
        (∑ y ∈ W.w.support, W.w y * (exp (dot y l) * cos (dot y θ) - 1) +
          ∑ y ∈ W.w.support, W.w y * (exp (-dot y l) * cos (dot y θ) - 1)) / 2 := by
      rw [← Finset.sum_add_distrib, Finset.sum_div]
      refine Finset.sum_congr rfl fun y _ => ?_
      rw [cosh_eq]; ring
    rw [h2, h1]; ring
  rw [← h, tiltEval_poly, Complex.re_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun y _ => ?_
  rw [Complex.re_ofReal_mul, Complex.sub_re, Complex.exp_re]
  simp; ring

end Walk

end LatticeWalk.Decay
