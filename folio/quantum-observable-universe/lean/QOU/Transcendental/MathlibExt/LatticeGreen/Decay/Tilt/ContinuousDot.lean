import MathlibExt.LatticeWalkFrame
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.Pi
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.Normed.Algebra.Exponential
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt.MeasurableSetZone

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt`: `continuous_dot`. -/

set_option autoImplicit false

open MeasureTheory Real

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

@[fun_prop] theorem continuous_dot (y : ι → ℤ) : Continuous (dot (R := ℝ) y) := by
  unfold dot; fun_prop

end LatticeWalk.Decay
