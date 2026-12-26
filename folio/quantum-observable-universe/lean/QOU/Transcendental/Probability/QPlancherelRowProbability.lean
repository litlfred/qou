import QOU.Transcendental.Probability.QPlancherelLawOfLargeNumbers

/-!
# Law of large numbers in probability

Let `0 < q < 1` and let `λ` have law `M_{n,q}`. For every row `i ≥ 0`, `λᵢ / n → (1 - q) qⁱ` in
probability. This is Theorem 1 of Féray and Méliot, with rows numbered from `0`.

Archimedean step: T3 tendsto_prob_rowLen

Reference: V. Féray, P.-L. Méliot, *Asymptotics of q-Plancherel measures*, arXiv 1001.2180v2,
Theorem 1.
-/

set_option autoImplicit false

open Finset Filter Topology QOU.Mathlib

namespace QOU.QPlancherelProcess

/-- **Law of large numbers**, in probability. -/
-- Ref: [feray-meliot2012] Theorem 1
theorem tendsto_prob_rowLen {q : ℝ} (h0 : 0 < q) (h1 : q < 1) (i : ℕ) {ε : ℝ} (hε : 0 < ε) :
    Tendsto (fun n : ℕ => ∑ μ : Level n with ε ≤ |(μ.1.rowLen i : ℝ) / n - (1 - q) * q ^ i|,
      qPlancherel q μ.1) atTop (𝓝 0) := by
  have hq : ∀ k, 0 < k → IsUnit (qnum q k) := fun k hk => (qnum_pos h0 hk).ne'.isUnit
  have hU := (tendsto_mean_abs_rowLen h0 h1 i).div_const ε
  rw [zero_div] at hU
  refine squeeze_zero (fun n => sum_nonneg fun μ _ => qPlancherel_nonneg h0 hq μ.1) (fun n => ?_) hU
  rw [le_div_iff₀ hε, sum_mul]
  refine le_trans (sum_le_sum fun μ hμ => mul_le_mul_of_nonneg_left (mem_filter.mp hμ).2
    (qPlancherel_nonneg h0 hq μ.1)) (sum_le_sum_of_subset_of_nonneg (filter_subset _ _) fun μ _ _ =>
      mul_nonneg (qPlancherel_nonneg h0 hq μ.1) (abs_nonneg _))

end QOU.QPlancherelProcess
