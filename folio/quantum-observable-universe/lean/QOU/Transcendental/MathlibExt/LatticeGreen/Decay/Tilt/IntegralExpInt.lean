import MathlibExt.LatticeWalkFrame
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.Pi
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.Normed.Algebra.Exponential
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt.TiltCharApply

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt`: `integral_exp_int`. -/

set_option autoImplicit false

open MeasureTheory Real

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

theorem integral_exp_int (n : ℤ) : ∫ x in Set.Icc (-π) π, Complex.exp (n * x * Complex.I) =
    if n = 0 then (2 * π : ℂ) else 0 := by
  rw [integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le (by linarith [pi_pos])]
  split_ifs with h
  · subst h; simp; ring
  · have hn : (n * Complex.I : ℂ) ≠ 0 := mul_ne_zero (by exact_mod_cast h) Complex.I_ne_zero
    have e : (fun x : ℝ => Complex.exp (n * x * Complex.I)) =
        fun x : ℝ => Complex.exp (n * Complex.I * x) := by
      funext x; congr 1; ring
    rw [e, integral_exp_mul_complex hn, div_eq_zero_iff]
    left
    rw [sub_eq_zero, show (n * Complex.I * (π : ℝ) : ℂ) =
      n * Complex.I * ((-π : ℝ) : ℂ) + n * (2 * π * Complex.I) by push_cast; ring,
      Complex.exp_add, Complex.exp_int_mul_two_pi_mul_I, mul_one]

end LatticeWalk.Decay
