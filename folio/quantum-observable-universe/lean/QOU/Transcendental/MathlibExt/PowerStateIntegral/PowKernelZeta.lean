import QOU.Transcendental.MathlibExt.PowerStateIntegral.Defs

/-!
# The integrand as a function of the parameter

One step of `PowerStateIntegral.lean`.

The parameter occurs in one exponential only.

Archimedean step: T3 powKernel_zeta
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

/-- Four neighbouring parameters combine to the factor of the shift. -/
theorem powKernel_zeta (A D : ℕ) (b β ζ w : ℂ) :
    powKernel A D b (ζ - A * β) w - 3 * powKernel A D b (ζ + (1 - A) * β) w +
        3 * powKernel A D b (ζ + (2 - A) * β) w - powKernel A D b (ζ + (3 - A) * β) w =
      ((exp (2 * Real.pi * I * β * w))⁻¹ ^ A * (1 - exp (2 * Real.pi * I * β * w)) ^ 3) * powKernel A D b ζ w := by
  have e : ∀ k : ℕ, exp (2 * Real.pi * I * (ζ + (k - A) * β) * w) = exp (2 * Real.pi * I * β * w) ^ k *
      (exp (2 * Real.pi * I * β * w))⁻¹ ^ A * exp (2 * Real.pi * I * ζ * w) := fun k => by
    rw [← exp_neg, ← exp_nat_mul, ← exp_nat_mul, ← exp_add, ← exp_add]; congr 1; ring
  have e0 := e 0
  have e1 := e 1
  have e2 := e 2
  have e3 := e 3
  rw [Nat.cast_zero, show ζ + (0 - A) * β = ζ - A * β by ring] at e0
  push_cast at e1 e2 e3
  unfold powKernel
  rw [e0, e1, e2, e3]
  ring

end Complex.Faddeev
