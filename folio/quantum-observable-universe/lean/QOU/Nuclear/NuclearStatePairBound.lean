import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith

/-!
# The nuclear state cannot raise the pair binding (bean qou-djv9, item 3)

Probe `computations/probes/nuclear_state_pair_bound/` computes exactly, at `A = 4` with total spin and isospin 0, that the channel
counts `n₁₀`, `n₀₁` take the values `0`, `3/2`, `3` on the three symmetry sectors. The maximum `3` occurs on the unique totally
antisymmetric spin-isospin state. This file proves the consequence: under the count bounds and nonnegative channel weights, the
pair binding of any such state is at most that of the forced state. Audit: `docs/audits/2026-12-27-nuclear-state-pair-bound.md`.
-/

namespace QOU.Nuclear.NuclearStatePairBound

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Pair binding of a state with channel counts `n10`, `n01`. -/
def pairBinding (V10 V01 n10 n01 : R) : R := V10 * n10 + V01 * n01

/-- With counts at most 3 and nonnegative weights, the binding is at most the forced-state value `3V₁₀ + 3V₀₁`. -/
theorem pairBinding_le_forced {V10 V01 n10 n01 : R} (h10 : 0 ≤ V10) (h01 : 0 ≤ V01)
    (hn10 : n10 ≤ 3) (hn01 : n01 ≤ 3) :
    pairBinding V10 V01 n10 n01 ≤ 3 * V10 + 3 * V01 := by
  unfold pairBinding
  nlinarith [mul_le_mul_of_nonneg_left hn10 h10, mul_le_mul_of_nonneg_left hn01 h01]

/-- Hence `B₄ ≤ 6 V₁₀` once `V₀₁ ≤ V₁₀`: the helium-4/deuteron ratio cannot exceed 6 for any spin-0, isospin-0 state. -/
theorem pairBinding_le_six {V10 V01 n10 n01 : R} (h10 : 0 ≤ V10) (h01 : 0 ≤ V01) (hle : V01 ≤ V10)
    (hn10 : n10 ≤ 3) (hn01 : n01 ≤ 3) :
    pairBinding V10 V01 n10 n01 ≤ 6 * V10 := by
  have := pairBinding_le_forced h10 h01 hn10 hn01
  linarith

end QOU.Nuclear.NuclearStatePairBound
