import MathlibExt.LatticeWalkFrame
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.Pi
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.Normed.Algebra.Exponential
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt.SymbNonneg

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt`: `tiltEval_poly`. -/

set_option autoImplicit false

open MeasureTheory Real

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)

/-- The Laurent polynomial `t (∑ w(y) z^y - ∑ w(y))`. -/
noncomputable def poly (t : ℝ) : AddMonoidAlgebra ℂ (ι → ℤ) :=
  ∑ y ∈ W.w.support, ((t * W.w y : ℝ) : ℂ) •
    (AddMonoidAlgebra.of ℂ (ι → ℤ) (Multiplicative.ofAdd y) - 1)

theorem tiltEval_poly (t : ℝ) (l θ : ι → ℝ) : tiltEval l θ (W.poly t) =
    ∑ y ∈ W.w.support, ((t * W.w y : ℝ) : ℂ) *
      (Complex.exp ((dot y l : ℝ) + (dot y θ : ℝ) * Complex.I) - 1) := by
  rw [poly, map_sum]
  refine Finset.sum_congr rfl fun y _ => ?_
  rw [map_smul, map_sub, map_one, tiltEval, AddMonoidAlgebra.lift_of, tiltChar_apply, smul_eq_mul]

end Walk

end LatticeWalk.Decay
