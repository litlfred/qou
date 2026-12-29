import MathlibExt.LatticeWalkFrame
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.Pi
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.Normed.Algebra.Exponential
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt.IntegralExpTiltEval

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt`: `integral_exp_tilt_eq`. -/

set_option autoImplicit false

open MeasureTheory Real

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

theorem integral_exp_tilt_eq [DecidableEq ι] (l : ι → ℝ) (x : ι → ℤ)
    (p : AddMonoidAlgebra ℂ (ι → ℤ)) :
    ∫ θ in zone ι, Complex.exp (tiltEval l θ p) *
        Complex.exp (-((dot x l : ℝ) + (dot x θ : ℝ) * Complex.I)) =
      ∫ θ in zone ι, Complex.exp (tiltEval 0 θ p) *
        Complex.exp (-((dot x 0 : ℝ) + (dot x θ : ℝ) * Complex.I)) :=
  (integral_exp_tiltEval l x p).unique (integral_exp_tiltEval 0 x p)


/-! ### The heat kernel of a symmetric walk -/

end LatticeWalk.Decay
