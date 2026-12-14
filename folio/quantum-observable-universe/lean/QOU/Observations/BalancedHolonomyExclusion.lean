import QOU.BringsSurface.collatz_no_cycles
import QOU.Observations.collatz_cycle_classification

/-!
# Balanced-holonomy exclusion and the cycle classification, as one statement

Formalisation of `prop:balanced-holonomy-exclusion`, assembled from the two
sorry-free files that prove its parts:

* `QOU.BringsSurface.collatz_no_cycles` — item 1. Over any commutative ring in
  which `[2]_q = q + 1` is not a unit, `[3]_q^{k_odd} ≠ [2]_q^k` for `k ≥ 1`
  (`balanced_holonomy_excluded`). Over `ℝ`: the plastic-number coincidence
  `[3]_ρ^3 = [2]_ρ^5` at `ρ^3 = ρ + 1`
  (`plastic_constant_balanced_holonomy_coincidence`), the exclusion of a
  balanced cycle by the positive additive drift `B > 0`
  (`affineWord_no_fixed_point_of_balanced`), and the all-even case `P = 0`
  (`all_even_cycle_iff_zero`).
* `QOU.Observations.collatz_cycle_classification` — item 2. The periodic orbits
  of the map on `ℤ[q^{±1}]` start at `0`, `-q⁻²`, `q⁻¹` or `1 + q⁻¹`
  (`laurent_cycle_classification`).

-- Ref: [collatz1937]
-/

namespace QOU.AppendixSurreals.BalancedHolonomyExclusion

open QOU.AlgebraicSubstrate LaurentPolynomial

universe u

/-- **`prop:balanced-holonomy-exclusion`.**

1. In any commutative ring where `q + 1` is not a unit, `(q² + q + 1)^{k_odd} ≠ (q + 1)^k`
   for `k ≥ 1`. Over `ℝ`, `[3]_ρ^3 = [2]_ρ^5` does hold at a root of `ρ³ = ρ + 1`; yet any
   affine cycle word with positive multipliers, non-negative shifts and at least one positive
   shift (the non-divisible step at real `q > 0`) has no fixed point when its multiplicative
   holonomy is `1`, and the all-divisible cycle at real `q > 0` forces `P = 0`.
2. Every periodic orbit of the map on `ℤ[q^{±1}]` (`(q + 1) P' = P` or
   `(q + 1) P' = (q² + q + 1) P + 1` at each step) starts at `0`, `-q⁻²`, `q⁻¹` or
   `1 + q⁻¹`. -/
theorem balanced_holonomy_exclusion_and_classification :
    (∀ {R : Type u} [CommRing R] (q : R), ¬ IsUnit (q + 1) →
        ∀ {ko k : ℕ}, 1 ≤ k → (q ^ 2 + q + 1) ^ ko ≠ (q + 1) ^ k) ∧
    (∀ ρ : ℝ, ρ ^ 3 = ρ + 1 → (1 + ρ + ρ ^ 2) ^ 3 = (1 + ρ) ^ 5) ∧
    (∀ {N : ℕ} (a b : Fin N → ℝ), (∀ i, 0 < a i) → (∀ i, 0 ≤ b i) → (∃ i₀, 0 < b i₀) →
        (affineWordParams a b).1 = 1 → ¬ ∃ P : ℝ, affineWordEval a b P = P) ∧
    (∀ {q : ℝ}, 0 < q → ∀ {k : ℕ}, 1 ≤ k → ∀ P : ℝ,
        (1 - 1 / (q + 1) ^ k) * P = 0 ↔ P = 0) ∧
    (∀ (P : ℕ → LaurentPolynomial ℤ) (K : ℕ), 1 ≤ K → P K = P 0 →
        (∀ j < K, (T 1 + 1) * P (j + 1) = P j ∨
          (T 1 + 1) * P (j + 1) = (T 2 + T 1 + 1) * P j + 1) →
        P 0 = 0 ∨ P 0 = -T (-2) ∨ P 0 = T (-1) ∨ P 0 = 1 + T (-1)) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro R _ q hnu ko k hk
    exact balanced_holonomy_excluded (q + 1) (q ^ 2 + q + 1) q (by ring) hnu hk
  · intro ρ hρ
    exact plastic_constant_balanced_holonomy_coincidence ρ hρ
  · intro N a b ha hb hodd hA
    exact ((affineWord_no_fixed_point_of_balanced (q := 1) one_pos a b ha hb hodd).2.2.2) hA
  · intro q hq k hk P
    exact all_even_cycle_iff_zero hq hk P
  · intro P K hK1 hK hstep
    exact QOU.AppendixSurreals.CollatzCycleClassification.laurent_cycle_classification
      P K hK1 hK hstep

end QOU.AppendixSurreals.BalancedHolonomyExclusion
