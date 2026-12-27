import MathlibExt.LatticeWalkFrame
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.Pi
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.Normed.Algebra.Exponential
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt.IntegralExpInt

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt`: `integral_char`. -/

set_option autoImplicit false

open MeasureTheory Real

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

/-- Orthogonality of the characters of the torus. -/
theorem integral_char [DecidableEq ι] (y : ι → ℤ) :
    ∫ θ in zone ι, Complex.exp ((dot y θ : ℝ) * Complex.I) =
      if y = 0 then (2 * π : ℂ) ^ Fintype.card ι else 0 := by
  have e (θ : ι → ℝ) : Complex.exp ((dot y θ : ℝ) * Complex.I) =
      ∏ i, Complex.exp (y i * θ i * Complex.I) := by
    rw [← Complex.exp_sum, dot]; push_cast; rw [Finset.sum_mul]
  simp only [e]
  rw [zone, volume_pi, Measure.restrict_pi_pi,
    integral_fintype_prod_eq_prod (fun i (x : ℝ) => Complex.exp (y i * x * Complex.I))]
  simp only [integral_exp_int]
  split_ifs with h
  · subst h; simp
  · obtain ⟨i, hi⟩ := Function.ne_iff.1 h
    exact Finset.prod_eq_zero (Finset.mem_univ i) (if_neg hi)

end LatticeWalk.Decay
