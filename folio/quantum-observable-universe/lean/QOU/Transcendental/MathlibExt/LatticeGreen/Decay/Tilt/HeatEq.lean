import MathlibExt.LatticeWalkFrame
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.Pi
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.Normed.Algebra.Exponential
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt.TiltEvalZeroPoly

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt`: `heat_eq`. -/

set_option autoImplicit false

open MeasureTheory Real

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)

theorem heat_eq (t : ℝ) (x : ι → ℤ) : W.heat t x = ((2 * π) ^ Fintype.card ι)⁻¹ *
    (∫ θ in zone ι, Complex.exp (tiltEval 0 θ (W.poly t)) *
      Complex.exp (-((dot x 0 : ℝ) + (dot x θ : ℝ) * Complex.I))).re := by
  rw [heat]; congr 1
  have hc : IntegrableOn (fun θ => Complex.exp (tiltEval 0 θ (W.poly t)) *
      Complex.exp (-((dot x 0 : ℝ) + (dot x θ : ℝ) * Complex.I))) (zone ι) :=
    ((Complex.continuous_exp.comp (continuous_tiltEval 0 _)).mul
      (by fun_prop)).continuousOn.integrableOn_compact isCompact_zone
  refine Eq.trans ?_ (integral_re hc)
  refine integral_congr_ae (ae_of_all _ fun θ => ?_)
  beta_reduce
  rw [tiltEval_zero_poly, ← Complex.ofReal_exp]
  rw [RCLike.re_eq_complex_re, Complex.re_ofReal_mul, Complex.exp_re]
  simp [dot]

end Walk

end LatticeWalk.Decay
