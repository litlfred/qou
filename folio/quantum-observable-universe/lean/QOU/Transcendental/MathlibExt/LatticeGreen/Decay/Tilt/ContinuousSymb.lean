import MathlibExt.LatticeWalkFrame
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.Pi
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.Normed.Algebra.Exponential
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt.IntegralExpTiltEq

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt`: `continuous_symb`. -/

set_option autoImplicit false

open MeasureTheory Real

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)

/-- The symbol `ψ(θ) = ∑ w(y) (1 - cos (y · θ))` of the Laplacian `∑ w(y) (f(x) - f(x + y))`. -/
noncomputable def symb (θ : ι → ℝ) : ℝ := ∑ y ∈ W.w.support, W.w y * (1 - cos (dot y θ))

/-- The heat kernel. -/
noncomputable def heat (t : ℝ) (x : ι → ℤ) : ℝ :=
  ((2 * π) ^ Fintype.card ι)⁻¹ * ∫ θ in zone ι, exp (-(t * W.symb θ)) * cos (dot x θ)

@[fun_prop] theorem continuous_symb : Continuous W.symb := by unfold symb; fun_prop

end Walk

end LatticeWalk.Decay
