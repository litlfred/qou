import MathlibExt.LatticeWalkFrame
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.Pi
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.Normed.Algebra.Exponential
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt.ContinuousDot

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt`: `tiltChar_apply`. -/

set_option autoImplicit false

open MeasureTheory Real

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

/-- The complex character `y ↦ exp (y · (l + i θ))`. -/
noncomputable def tiltChar (l θ : ι → ℝ) : Multiplicative (ι → ℤ) →* ℂ where
  toFun y := Complex.exp ((dot y.toAdd l : ℝ) + (dot y.toAdd θ : ℝ) * Complex.I)
  map_one' := by simp [dot]
  map_mul' y z := by
    rw [← Complex.exp_add]; congr 1
    simp only [dot, toAdd_mul, Pi.add_apply]; push_cast
    simp only [add_mul, Finset.sum_add_distrib]; ring

theorem tiltChar_apply (l θ : ι → ℝ) (y : ι → ℤ) :
    tiltChar l θ (Multiplicative.ofAdd y) =
      Complex.exp ((dot y l : ℝ) + (dot y θ : ℝ) * Complex.I) := rfl

end LatticeWalk.Decay
