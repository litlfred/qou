import QOU.Transcendental.MathlibExt.BorelLaplace.LaplacePowEqFactorial
import QOU.Transcendental.MathlibExt.BorelResummation
import QOU.Transcendental.MathlibExt.BorelResummation.AbsBorelTransformValueLeOfGevrey1
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-!
# `BorelLaplace`, step 2 of 7: `laplace_borel_term`

Split from `QOU.Transcendental.MathlibExt.BorelLaplace` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 laplace_borel_term
-/

namespace Borel
open scoped Nat
open MeasureTheory Set

/-- **Per-term Borel recovery**: the `n`-th term of the Borel transform,
    `(aₙ/n!)(z t)ⁿ`, Laplace-integrates back to the `n`-th term `aₙ zⁿ` of the
    original series. The Borel division by `n!` and the Laplace multiplication
    by `n!` (from `laplace_pow_eq_factorial`) cancel exactly — the mechanism of
    Borel resummation, term by term. -/
theorem laplace_borel_term (a : ℕ → ℝ) (z : ℝ) (n : ℕ) :
    ∫ t in Ioi (0 : ℝ), Real.exp (-t) * (borelCoeff a n * (z * t) ^ n)
      = a n * z ^ n := by
  have key : ∀ t : ℝ,
      Real.exp (-t) * (borelCoeff a n * (z * t) ^ n)
        = (borelCoeff a n * z ^ n) * (Real.exp (-t) * t ^ n) := by
    intro t; rw [mul_pow]; ring
  rw [setIntegral_congr_fun measurableSet_Ioi (fun t _ => key t),
    integral_const_mul, laplace_pow_eq_factorial]
  have hn : (n ! : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero n)
  unfold borelCoeff
  field_simp
end Borel
