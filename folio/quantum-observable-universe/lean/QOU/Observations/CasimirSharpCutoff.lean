import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic.Ring

/-!
# The sharp cutoff of the Casimir mode sum has no constant term

Docs: `docs/audits/2026-12-14-casimir-mode-count.md`. The plate modes give the divergent
sum `Σ n³`. Cut off sharply at `N`, it is the polynomial `N²(N+1)²/4`, which vanishes to
second order at `N = 0`: its constant term is `0`. So a sharp cutoff, including a cutoff at
a surreal `ω`, does not produce `ζ(-3) = 1/120`; that value is the finite part for a smooth
regulator. Over `ℕ`, no division.
-/

namespace QOU.Observations.CasimirSharpCutoff

open Finset

/-- `4 Σ_{n ≤ N} n³ = N² (N+1)²`. -/
theorem four_mul_sum_cubes (N : ℕ) :
    4 * ∑ n ∈ range (N + 1), n ^ 3 = N ^ 2 * (N + 1) ^ 2 := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [sum_range_succ, mul_add, ih]
    ring

/-- The sharp-cutoff sum is divisible by `N²`: no constant or linear term. -/
theorem sq_dvd_four_mul_sum_cubes (N : ℕ) :
    N ^ 2 ∣ 4 * ∑ n ∈ range (N + 1), n ^ 3 :=
  ⟨(N + 1) ^ 2, four_mul_sum_cubes N⟩

end QOU.Observations.CasimirSharpCutoff
