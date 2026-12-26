import MathlibExt.LatticeWalkFrame
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.Pi
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.Normed.Algebra.Exponential
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt.ContinuousSymb

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt`: `continuous_quad`. -/

set_option autoImplicit false

open MeasureTheory Real

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)

@[fun_prop] theorem continuous_quad : Continuous W.quad := by unfold quad; fun_prop

end Walk

end LatticeWalk.Decay
