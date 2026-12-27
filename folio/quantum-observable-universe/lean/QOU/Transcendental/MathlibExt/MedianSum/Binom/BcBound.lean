import QOU.Transcendental.MathlibExt.MedianSum.Binom.SummableNormBc

/-!
# The binomial series of `(1 - x)^p` and its remainder: `bc_bound`

A step of `Binom`.

Archimedean step: T2 bc_bound
-/

set_option autoImplicit false

open Complex Set Filter Topology

namespace MathlibExt.MedianSum

theorem bc_bound (p : ℝ) : ∃ K, 0 ≤ K ∧ ∀ n, ‖bc p n‖ ≤ K * 2 ^ n := by
  refine ⟨∑' n, ‖bc p n‖ * (1 / 2 : ℝ) ^ n, tsum_nonneg fun n => by positivity, fun n => ?_⟩
  have := (summable_norm_bc p).le_tsum n fun j _ => by positivity
  calc ‖bc p n‖ = ‖bc p n‖ * (1 / 2 : ℝ) ^ n * 2 ^ n := by
        rw [mul_assoc, ← mul_pow]; norm_num
    _ ≤ _ := by gcongr

end MathlibExt.MedianSum
