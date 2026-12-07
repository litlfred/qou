import QOU.Core.QStepIdentities
import Mathlib.Algebra.BigOperators.NatAntidiagonal
import Mathlib.Tactic.LinearCombination

/-!
# The colour weight is the sorted-word probability of the `𝒟²` step law

Pure algebra over a commutative ring; no measured value. Follows
`docs/audits/2026-12-07-mass-tower-filtered-locality.md`, gap "derive the colour walk from 𝒟".

Write `x = q`, `xi = q⁻¹` (`x · xi = 1`), `t = [2] = x + xi` and `T = t⁻¹` (`t · T = 1`). The colour
weight is `τ_k = [k+1] Tᵏ` (`ColourTailBound.tau`, `bal t (k+1)` the balanced `q`-integer).

* `bal_succ_eq_sum` : `[k+1] = Σ_{a+b=k} xᵃ xiᵇ`, the `q`-weights of the `k+1` sorted monomials
  `v₀ᵃ v₁ᵇ` of `Symᵏ V`, the space `P_k` projects onto.
* `tau_sorted_words` : `[k+1] Tᵏ = Σ_{a+b=k} αᵃ βᵇ` with `α = xT = q/[2]`, `β = xiT = q⁻¹/[2]`.
* `step_law_convex`, `step_law_ratio`, `step_law_vertical` : `α + β = 1`, `β = q⁻² α`, and
  `α (1 + q⁻²) = 1`.

So `τ_k` is the probability that `k` independent steps, each vertical with probability `α` and
horizontal with probability `β`, form a sorted word (all vertical steps before all horizontal
ones). The step law `(α, β) ∝ (1, q⁻²)` is the weight pair of `𝒟²`: the corpus splits
`𝒟 = q⁻¹∇_H + ∇_V` (`DiracHorizontalVerticalWeights.dirac_split`), so `𝒟²` weighs the vertical
(Reeb) part by `1` and the horizontal part by `q⁻²`. Normalised by their sum `1 + q⁻² = q⁻¹[2]`,
these are exactly `α` and `β`. The colour decay rate `q/[2] = 1/(1 + q⁻²)` is the normalised
vertical weight of `𝒟²`.

* `tau_not_geometric` : `τ₁ = 1` but `τ₂ = 1 − T²`. So `τ` is not a constant-rate survival law
  `ρᵏ` (that needs `τ₂ = τ₁²`). In particular it is not the survival law of `𝒟` itself, whose
  raising weight `q⁻¹` is constant. The selection "sorted word" (the `q`-symmetriser `P_k`) is the
  extra input; the step law comes from `𝒟²`.
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.ColourWalkSortedWords

open Finset QOU.Core.QStepIdentities

variable {R : Type*} [CommRing R]

/-- Weights of the sorted monomials of degree `k`. -/
def sortedSum (x xi : R) (k : ℕ) : R :=
  ∑ p ∈ antidiagonal k, x ^ p.1 * xi ^ p.2

theorem sortedSum_step {x xi : R} (h : x * xi = 1) (k : ℕ) :
    (x + xi) * sortedSum x xi (k + 1) = sortedSum x xi (k + 2) + sortedSum x xi k := by
  have hx : x * sortedSum x xi (k + 1) = sortedSum x xi (k + 2) - xi ^ (k + 2) := by
    unfold sortedSum
    rw [show k + 2 = k + 1 + 1 from rfl, Nat.sum_antidiagonal_succ (n := k + 1), mul_sum, pow_zero, one_mul,
      add_sub_cancel_left]
    exact sum_congr rfl fun p _ => by ring
  have hxi : xi * sortedSum x xi (k + 1) = xi ^ (k + 2) + sortedSum x xi k := by
    unfold sortedSum
    rw [Nat.sum_antidiagonal_succ, mul_add, mul_sum, pow_zero, one_mul]
    congr 1
    · ring
    · refine sum_congr rfl fun p _ => ?_
      linear_combination (x ^ p.1 * xi ^ p.2) * h
  linear_combination hx + hxi

/-- `[k+1] = Σ_{a+b=k} xᵃ xiᵇ`. -/
theorem bal_succ_eq_sum {x xi : R} (h : x * xi = 1) : ∀ k : ℕ,
    bal (x + xi) (k + 1) = sortedSum x xi k
  | 0 => by simp [bal, sortedSum]
  | 1 => by
      simp [bal, sortedSum, Nat.antidiagonal_succ]
      ring
  | k + 2 => by
      rw [show k + 2 + 1 = (k + 1) + 2 from rfl, bal, bal_succ_eq_sum h (k + 1),
        bal_succ_eq_sum h k, sortedSum_step h k]
      ring

/-- **The colour weight is a sorted-word probability.** -/
theorem tau_sorted_words {x xi T : R} (h : x * xi = 1) (k : ℕ) :
    bal (x + xi) (k + 1) * T ^ k = ∑ p ∈ antidiagonal k, (x * T) ^ p.1 * (xi * T) ^ p.2 := by
  rw [bal_succ_eq_sum h, sortedSum, sum_mul]
  refine sum_congr rfl fun p hp => ?_
  rw [mem_antidiagonal] at hp
  rw [mul_pow, mul_pow, ← hp, pow_add]
  ring

theorem step_law_convex {x xi T : R} (hT : (x + xi) * T = 1) : x * T + xi * T = 1 := by
  linear_combination hT

theorem step_law_ratio {x xi T : R} (h : x * xi = 1) : xi * T = xi ^ 2 * (x * T) := by
  linear_combination (-(xi * T)) * h

/-- The vertical step probability is `1/(1 + q⁻²)`. -/
theorem step_law_vertical {x xi T : R} (h : x * xi = 1) (hT : (x + xi) * T = 1) :
    x * T * (1 + xi ^ 2) = 1 := by
  linear_combination hT + (xi * T) * h

/-- **Not a constant-rate law.** `τ₁ = 1` and `τ₂ = 1 − T²` (no use of `q q⁻¹ = 1` needed). -/
theorem tau_not_geometric {x xi T : R} (hT : (x + xi) * T = 1) :
    bal (x + xi) 2 * T = 1 ∧ bal (x + xi) 3 * T ^ 2 = 1 - T ^ 2 := by
  refine ⟨?_, ?_⟩
  · simp only [bal]
    linear_combination hT
  · simp only [bal]
    linear_combination ((x + xi) * T + 1) * hT

end QOU.MassTheory.MTower.ColourWalkSortedWords
