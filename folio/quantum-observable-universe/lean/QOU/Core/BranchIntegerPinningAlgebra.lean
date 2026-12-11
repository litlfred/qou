import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Analysis.SpecialFunctions.Complex.Log

/-!
# Algebraic half of `QOU.Transcendental.MassTheory.BranchIntegerPinning`

Per-theorem strangler (shard S2): the declarations below are algebraic (no limit, no
analytic function, no completion) and were moved out of `QOU.Transcendental.MassTheory.BranchIntegerPinning`
unchanged, in the same namespace, so every downstream name still resolves.
-/

namespace QOU.Archimedean

open Set

/-- Two integer multiples of `c ≠ 0` never differ by exactly `c/2`.

This is the entire arithmetic content of "a continuous function into `c·ℤ` cannot
move": the midpoint the intermediate value theorem hands back is not available. -/
theorem intMul_ne_intMul_add_half {c : ℝ} (hc : c ≠ 0) (k m : ℤ) :
    c * (k : ℝ) ≠ c * (m : ℝ) + c / 2 := by
  intro h
  have key : c * (2 * (k : ℝ) - 2 * (m : ℝ) - 1) = 0 := by linear_combination 2 * h
  have h0 : 2 * (k : ℝ) - 2 * (m : ℝ) - 1 = 0 := (mul_eq_zero.mp key).resolve_left hc
  have hz : (2 * k - 2 * m - 1 : ℤ) = 0 := by exact_mod_cast h0
  omega

end QOU.Archimedean

