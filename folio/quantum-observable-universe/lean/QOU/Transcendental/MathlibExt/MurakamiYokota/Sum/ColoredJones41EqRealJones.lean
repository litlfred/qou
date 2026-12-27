import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Analysis.Real.Pi.Bounds
import QCalculus.HabiroNewtonLadder

/-!
# The Habiro-Le sum of the figure-eight knot on the unit circle: `coloredJones41_eq_realJones`

A step of `Sum`.

Archimedean step: T3 coloredJones41_eq_realJones
-/

set_option autoImplicit false

open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41 coloredJones41_eq_newton_sum newtonLadder lam)

namespace MathlibExt.MurakamiYokota

/-- The factor `2 cos (2πt) - 2 cos (2π(1-t)(j+1)/N)` of the Habiro-Le sum at
`q = exp (2πi(1-t)/N)`. -/
noncomputable def fac (t : ℝ) (N j : ℕ) : ℝ :=
  2 * Real.cos (2 * Real.pi * t) - 2 * Real.cos (2 * Real.pi * (1 - t) * (j + 1) / N)

/-- The Habiro-Le sum at `q = exp (2πi(1-t)/N)`, a real number. -/
noncomputable def realJones (t : ℝ) (N : ℕ) : ℝ :=
  ∑ k ∈ Finset.range N, ∏ j ∈ Finset.range k, fac t N j

theorem coloredJones41_eq_realJones (t : ℝ) {N : ℕ} (hN : 0 < N) :
    coloredJones41 (Complex.exp ((-(2 * Real.pi * t * Complex.I) + 2 * Real.pi * Complex.I) / N)) N
      = (realJones t N : ℂ) := by
  have hN' : (N : ℂ) ≠ 0 := by exact_mod_cast hN.ne'
  rw [coloredJones41_eq_newton_sum (Complex.exp_ne_zero _).isUnit, realJones]
  push_cast
  refine Finset.sum_congr rfl fun k _ => Finset.prod_congr rfl fun j _ => ?_
  have h : ∀ m : ℕ, lam (Complex.exp ((-(2 * Real.pi * t * Complex.I) +
      2 * Real.pi * Complex.I) / N)) m = 2 * Complex.cos (2 * Real.pi * (1 - t) * m / N) := by
    intro m
    rw [lam, Ring.inverse_eq_inv', ← Complex.exp_nat_mul, ← Complex.exp_neg, Complex.cos]
    rw [mul_div_cancel₀ _ (two_ne_zero)]
    congr 2 <;> ring
  rw [h, h, fac, mul_div_cancel_right₀ _ hN']
  push_cast
  congr 2
  rw [show (2 * (Real.pi : ℂ) * (1 - t)) = 2 * Real.pi - 2 * Real.pi * t by ring,
    Complex.cos_two_pi_sub]

end MathlibExt.MurakamiYokota
