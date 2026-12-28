import QOU.Transcendental.MassTheory.CrewPartialTheta.Proposition33.SinesAt

/-!
# Partial theta series of torus knots: Proposition 3.3: `sqrt_cancel`

A step of `Proposition33`.

Archimedean step: T2 sqrt_cancel
-/

set_option autoImplicit false

open Complex MathlibExt.PartialTheta
open scoped Real

namespace QOU.MassTheory.CrewPartialTheta

variable {s t n m : ℕ}

theorem sqrt_cancel (hs : 0 < s) (ht : 0 < t) :
    (Real.sqrt (s * t / 8) : ℂ) * Real.sqrt (8 / (s * t)) = 1 := by
  have h1 : (0 : ℝ) < s := by exact_mod_cast hs
  have h2 : (0 : ℝ) < t := by exact_mod_cast ht
  rw [← ofReal_mul, ← Real.sqrt_mul (by positivity),
    show (s * t / 8 * (8 / (s * t)) : ℝ) = 1 by field_simp, Real.sqrt_one, ofReal_one]

end QOU.MassTheory.CrewPartialTheta
