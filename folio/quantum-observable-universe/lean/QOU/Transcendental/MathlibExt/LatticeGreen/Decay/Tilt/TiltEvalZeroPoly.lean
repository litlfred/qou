import MathlibExt.LatticeWalkFrame
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.Pi
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.Normed.Algebra.Exponential
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt.ReTiltEvalPoly

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt`: `tiltEval_zero_poly`. -/

set_option autoImplicit false

open MeasureTheory Real

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)

theorem tiltEval_zero_poly (t : ℝ) (θ : ι → ℝ) :
    tiltEval 0 θ (W.poly t) = ((-(t * W.symb θ) : ℝ) : ℂ) := by
  have him : (tiltEval 0 θ (W.poly t)).im = 0 := by
    have h1 := W.sum_neg fun y => t * W.w y * sin (dot y θ)
    simp only [W.symm, dot_neg, sin_neg, mul_neg, Finset.sum_neg_distrib] at h1
    have h2 : (tiltEval 0 θ (W.poly t)).im = ∑ y ∈ W.w.support, t * W.w y * sin (dot y θ) := by
      rw [tiltEval_poly, Complex.im_sum]
      refine Finset.sum_congr rfl fun y _ => ?_
      rw [Complex.im_ofReal_mul, Complex.sub_im, Complex.exp_im]
      simp [dot]
    rw [h2]; linarith
  refine Complex.ext ?_ (by rw [him, Complex.ofReal_im])
  rw [re_tiltEval_poly, Complex.ofReal_re, symb, ← mul_neg, ← Finset.sum_neg_distrib]
  congr 1
  refine Finset.sum_congr rfl fun y _ => ?_
  rw [show dot y (0 : ι → ℝ) = 0 by simp [dot], cosh_zero]; ring

end Walk

end LatticeWalk.Decay
