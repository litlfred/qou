import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence.NormLeOfIndicial
import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence

/-!
# `FuchsianConvergence`, step 3 of 6: `norm_coeff_le`

Split from `QOU.Transcendental.BraidsAndKnots.FuchsianConvergence` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 norm_coeff_le
-/

namespace QOU.KZ.FuchsianConvergence

open Finset QOU.KZ.FuchsianFormal

variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R]

/-- **The coefficient estimate.** For a normalised formal solution and `k ≥ max(1, 4‖A‖)`,
`k ‖H_k‖ ≤ 2 ∑_{j<k} ‖M_{k-j}‖ ‖H_j‖`. -/
theorem norm_coeff_le (M H : ℕ → R) (h0 : H 0 = 1) (hH : IsFormalGauge M H) (k : ℕ)
    (hk0 : 0 < k) (hk : 4 * ‖M 0‖ ≤ k) :
    (k : ℝ) * ‖H k‖ ≤ 2 * ∑ j ∈ range k, ‖M (k - j)‖ * ‖H j‖ := by
  have hrec := ((isFormalGauge_iff M H h0).1 hH) k hk0
  calc (k : ℝ) * ‖H k‖ ≤ 2 * ‖indicial (M 0) k (H k)‖ := norm_le_of_indicial _ _ _ hk
    _ = 2 * ‖∑ j ∈ range k, M (k - j) * H j‖ := by rw [hrec]
    _ ≤ 2 * ∑ j ∈ range k, ‖M (k - j) * H j‖ := by gcongr; exact norm_sum_le _ _
    _ ≤ 2 * ∑ j ∈ range k, ‖M (k - j)‖ * ‖H j‖ := by gcongr; exact norm_mul_le _ _

end QOU.KZ.FuchsianConvergence
