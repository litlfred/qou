import MathlibExt.LatticeWalkFrame
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.Pi
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.Normed.Algebra.Exponential
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt.ContinuousTiltEval

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt`: `integral_tiltEval`. -/

set_option autoImplicit false

open MeasureTheory Real

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

/-- **Coefficients are tilted Fourier coefficients**, for every tilt `l`. -/
theorem integral_tiltEval [DecidableEq ι] (l : ι → ℝ) (x : ι → ℤ)
    (p : AddMonoidAlgebra ℂ (ι → ℤ)) :
    ∫ θ in zone ι, tiltEval l θ p * Complex.exp (-((dot x l : ℝ) + (dot x θ : ℝ) * Complex.I)) =
      (2 * π : ℂ) ^ Fintype.card ι * p.coeff x := by
  have e (θ : ι → ℝ) : tiltEval l θ p * Complex.exp (-((dot x l : ℝ) + (dot x θ : ℝ) * Complex.I)) =
      ∑ y ∈ p.coeff.support, p.coeff y * Complex.exp ((dot (y - x) l : ℝ)) *
        Complex.exp ((dot (y - x) θ : ℝ) * Complex.I) := by
    rw [tiltEval_apply, Finset.sum_mul]
    refine Finset.sum_congr rfl fun y _ => ?_
    rw [mul_assoc, mul_assoc, ← Complex.exp_add, ← Complex.exp_add]
    congr 2
    simp only [dot, Pi.sub_apply]; push_cast
    simp only [sub_mul, Finset.sum_sub_distrib]; ring
  simp only [e]
  rw [integral_finset_sum _ fun y _ => (Continuous.continuousOn
    (by fun_prop)).integrableOn_compact isCompact_zone]
  simp only [integral_const_mul, integral_char, sub_eq_zero, mul_ite, mul_zero]
  rw [Finset.sum_ite_eq']
  split_ifs with h
  · simp [dot]; ring
  · rw [Finsupp.notMem_support_iff.1 h]; simp

end LatticeWalk.Decay
