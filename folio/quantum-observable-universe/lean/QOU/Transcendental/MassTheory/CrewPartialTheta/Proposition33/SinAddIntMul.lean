import QOU.Transcendental.MassTheory.CrewPartialTheta.Source

/-!
# Partial theta series of torus knots: Proposition 3.3: `sin_add_int_mul`

A step of `Proposition33`.

Archimedean step: T2 sin_add_int_mul
-/

set_option autoImplicit false

open Complex MathlibExt.PartialTheta
open scoped Real

namespace QOU.MassTheory.CrewPartialTheta

variable {s t n m : ℕ}

/-- The matrix `S_{n,m}^{n',m'}` of the source. -/
noncomputable def smat (s t : ℕ) (p p' : ℕ × ℕ) : ℂ :=
  Real.sqrt (8 / (s * t)) * (-1) ^ (p.1 * p'.2 + p.2 * p'.1 + 1) *
    sin (p.1 * p'.1 * t / s * π) * sin (p.2 * p'.2 * s / t * π)

theorem sin_add_int_mul (x : ℂ) (j : ℤ) : sin (x + j * π) = (-1) ^ j * sin x := by
  have e0 : cos (j * π) = (-1) ^ j := by
    have := congrArg (fun x : ℝ => (x : ℂ)) (Real.cos_int_mul_pi_sub 0 j)
    rw [sub_zero, Real.cos_zero, mul_one] at this
    push_cast at this; exact this
  rw [sin_add, sin_int_mul_pi, e0]; ring

end QOU.MassTheory.CrewPartialTheta
