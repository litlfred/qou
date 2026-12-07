import Mathlib.Analysis.SpecialFunctions.Pow.Complex
import Mathlib.RingTheory.Algebraic.Integral

/-!
# Rational powers of natural numbers are algebraic

Moved out of `QOU.Transcendental.Zeta.GammaStandardRelations` by the per-theorem strangler
(names and namespace unchanged).
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.GammaStandard

open Complex

/-- `r^q` is algebraic for `r ∈ ℕ`, `q ∈ ℚ`. -/
theorem isAlgebraic_natCast_cpow_rat (r : ℕ) (q : ℚ) : IsAlgebraic ℚ ((r : ℂ) ^ (q : ℂ)) := by
  refine IsAlgebraic.of_pow (n := q.den) q.pos ?_
  rw [← cpow_nat_mul, show (q.den : ℂ) * q = (q.num : ℤ) by
    have h := Rat.mul_den_eq_num q
    have h' : ((q : ℂ) * (q.den : ℂ)) = (q.num : ℂ) := by exact_mod_cast h
    rw [mul_comm]; exact h', cpow_intCast]
  have : ((r : ℂ) ^ q.num) = algebraMap ℚ ℂ ((r : ℚ) ^ q.num) := by simp
  rw [this]; exact isAlgebraic_algebraMap _

end QOU.Transcendental.Zeta.GammaStandard
