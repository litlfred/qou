/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.QExponential.DenseRadiusEqZero

/-!
# The `q`-exponential, step 25 of 28: `factorial_asymptotic`

Each module carries one archimedean step (issue #12834). The overview is in
`QOU/Transcendental/MathlibExt/QExponential.lean`; the formal identities are in
`MathlibExt/QExponentialFormal.lean`, over a commutative ring.

Archimedean step: T1 factorial_asymptotic
-/

set_option autoImplicit false

open Filter Topology Finset

open scoped ENNReal NNReal

namespace MathlibExt.QExponential

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]

/-- **`‖q‖ < 1`.** `(1 - q)ⁿ [n]_q!` converges to a nonzero limit `(q; q)_∞`, with error `O(‖q‖ⁿ)`. -/
theorem factorial_asymptotic [CompleteSpace 𝕜] {q : 𝕜} (hq : ‖q‖ < 1) :
    ∏' k : ℕ, (1 - q ^ (k + 1)) ≠ 0 ∧ ∃ C, ∀ n,
      ‖(1 - q) ^ n * factorial q n - ∏' k : ℕ, (1 - q ^ (k + 1))‖ ≤ C * ‖q‖ ^ n := by
  have hs : Summable fun k : ℕ => ‖-q ^ (k + 1)‖ := by
    simp only [norm_neg, norm_pow]
    exact (summable_nat_add_iff 1).mpr (summable_geometric_of_lt_one (norm_nonneg _) hq)
  simp only [sub_eq_add_neg (1 : 𝕜) (q ^ _)]
  refine ⟨tprod_one_add_ne_zero_of_summable (fun k => ?_) hs, ?_⟩
  · rw [← sub_eq_add_neg]
    exact sub_ne_zero.mpr (pow_ne_one_of_lt_one hq k).symm
  have hl : Tendsto (poch q) atTop (𝓝 (∏' k : ℕ, (1 + -q ^ (k + 1)))) := by
    have := (multipliable_one_add_of_summable hs).hasProd.tendsto_prod_nat
    refine this.congr fun n => prod_congr rfl fun k _ => (sub_eq_add_neg _ _).symm
  obtain ⟨B, hB⟩ := hl.norm.bddAbove_range
  have h1 : ∀ n, dist (poch q n) (poch q (n + 1)) ≤ B * ‖q‖ * ‖q‖ ^ n := fun n => by
    have h2 : ‖poch q n‖ ≤ B := hB ⟨n, rfl⟩
    rw [dist_eq_norm, poch_succ, show poch q n - poch q n * (1 - q ^ (n + 1)) = poch q n * q ^ (n + 1) by ring,
      norm_mul, norm_pow, pow_succ']
    calc _ ≤ B * (‖q‖ * ‖q‖ ^ n) := mul_le_mul_of_nonneg_right h2 (by positivity)
      _ = _ := by ring
  refine ⟨B * ‖q‖ / (1 - ‖q‖), fun n => ?_⟩
  rw [one_sub_pow_mul_factorial, ← dist_eq_norm]
  refine (dist_le_of_le_geometric_of_tendsto _ _ hq h1 hl n).trans (le_of_eq ?_)
  ring

end MathlibExt.QExponential
