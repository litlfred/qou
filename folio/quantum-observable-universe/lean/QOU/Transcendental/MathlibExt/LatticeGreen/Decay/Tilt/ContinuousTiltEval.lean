import MathlibExt.LatticeWalkFrame
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.Pi
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.Normed.Algebra.Exponential
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt.TiltEvalApply

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt`: `continuous_tiltEval`. -/

set_option autoImplicit false

open MeasureTheory Real

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

theorem continuous_tiltEval (l : ι → ℝ) (p : AddMonoidAlgebra ℂ (ι → ℤ)) :
    Continuous fun θ => tiltEval l θ p := by
  simp only [tiltEval_apply]; fun_prop

end LatticeWalk.Decay
