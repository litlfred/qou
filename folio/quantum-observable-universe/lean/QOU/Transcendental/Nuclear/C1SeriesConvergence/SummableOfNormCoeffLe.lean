import Mathlib.Tactic
import Mathlib.Analysis.SpecificLimits.Normed
import QOU.Core.C1SeriesCoeffs

/-!
# `C1SeriesConvergence`, step 1 of 9: `summable_of_norm_coeff_le`

Split from `QOU.Transcendental.Nuclear.C1SeriesConvergence` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 summable_of_norm_coeff_le
-/

namespace QOU.QBeta.C1Series

/-- **Bounded coefficients ⇒ the power series converges on the open unit disc.**

i.e. radius of convergence `≥ 1`. -/
theorem summable_of_norm_coeff_le {a : ℕ → ℂ} {M : ℝ} (hM : ∀ k, ‖a k‖ ≤ M)
    {z : ℂ} (hz : ‖z‖ < 1) : Summable (fun k => a k * z ^ k) := by
  have hM0 : 0 ≤ M := le_trans (norm_nonneg (a 0)) (hM 0)
  refine Summable.of_norm_bounded (g := fun k => M * ‖z‖ ^ k) ?_ ?_
  · exact (summable_geometric_of_lt_one (norm_nonneg z) hz).mul_left M
  · intro k
    rw [norm_mul, norm_pow]
    exact mul_le_mul_of_nonneg_right (hM k) (pow_nonneg (norm_nonneg z) k)
end QOU.QBeta.C1Series
