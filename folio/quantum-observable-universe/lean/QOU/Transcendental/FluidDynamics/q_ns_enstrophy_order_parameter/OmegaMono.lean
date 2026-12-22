import QOU.Transcendental.FluidDynamics.q_ns_enstrophy_order_parameter

/-!
# `q_ns_enstrophy_order_parameter`, step 2 of 14: `omega_mono`

Split from `QOU.Transcendental.FluidDynamics.q_ns_enstrophy_order_parameter` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 omega_mono
-/

namespace QOU.FluidDynamics.EnstrophyOrderParameter

open Filter Topology Set
open QOU.QInteger

/-- **Monotonicity.**  If the enstrophy series converges at `q₀`, it converges
    at every `q ∈ (1, q₀]` and its sum there is at most the sum at `q₀`. -/
theorem omega_mono {a : ℕ → ℝ} {q q₀ : ℝ} (hq : 1 < q) (hqq₀ : q ≤ q₀)
    (hsum : Summable fun k => qIntBal q₀ k ^ 2 * a k ^ 2) :
    Summable (fun k => qIntBal q k ^ 2 * a k ^ 2) ∧ omega a q ≤ omega a q₀ := by
  have hle := omega_term_mono (a := a) hq hqq₀
  have hnn : ∀ k, 0 ≤ qIntBal q k ^ 2 * a k ^ 2 :=
    fun k => mul_nonneg (sq_nonneg _) (sq_nonneg _)
  have hs : Summable (fun k => qIntBal q k ^ 2 * a k ^ 2) :=
    Summable.of_nonneg_of_le hnn hle hsum
  exact ⟨hs, hs.tsum_le_tsum hle hsum⟩

end QOU.FluidDynamics.EnstrophyOrderParameter
