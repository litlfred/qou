import MathlibExt.LatticeWalkFrame
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.Pi
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.Normed.Algebra.Exponential
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt.ContinuousQuad

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt`: `symb_nonneg`. -/

set_option autoImplicit false

open MeasureTheory Real

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)

theorem symb_nonneg (θ : ι → ℝ) : 0 ≤ W.symb θ :=
  Finset.sum_nonneg fun y _ => mul_nonneg (W.nonneg y) (by linarith [cos_le_one (dot y θ)])

end Walk

end LatticeWalk.Decay
