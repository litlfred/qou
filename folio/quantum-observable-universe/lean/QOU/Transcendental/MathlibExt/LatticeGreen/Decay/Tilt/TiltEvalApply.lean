import MathlibExt.LatticeWalkFrame
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.Pi
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.Normed.Algebra.Exponential
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt.IntegralChar

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt`: `tiltEval_apply`. -/

set_option autoImplicit false

open MeasureTheory Real

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

/-- The value of a Laurent polynomial at the tilted point. -/
noncomputable def tiltEval (l θ : ι → ℝ) : AddMonoidAlgebra ℂ (ι → ℤ) →ₐ[ℂ] ℂ :=
  AddMonoidAlgebra.lift ℂ ℂ (ι → ℤ) (tiltChar l θ)

theorem tiltEval_apply (l θ : ι → ℝ) (p : AddMonoidAlgebra ℂ (ι → ℤ)) :
    tiltEval l θ p =
      ∑ y ∈ p.coeff.support, p.coeff y * Complex.exp ((dot y l : ℝ) + (dot y θ : ℝ) * Complex.I) :=
  (AddMonoidAlgebra.lift_apply (tiltChar l θ) p).trans (Finset.sum_congr rfl fun _ _ => rfl)

end LatticeWalk.Decay
