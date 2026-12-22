import QOU.Transcendental.FluidDynamics.q_ns_enstrophy_order_parameter.OmegaMono
import QOU.Transcendental.FluidDynamics.q_ns_enstrophy_order_parameter

/-!
# `q_ns_enstrophy_order_parameter`, step 3 of 14: `omega_not_tendsto_atTop`

Split from `QOU.Transcendental.FluidDynamics.q_ns_enstrophy_order_parameter` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 omega_not_tendsto_atTop
-/

namespace QOU.FluidDynamics.EnstrophyOrderParameter

open Filter Topology Set
open QOU.QInteger

/-- **Part A fails for `q`-independent amplitudes.**  If the enstrophy is finite
    at a single `q₀ > 1`, then `Ω(q)` does not tend to `+∞` as `q → 1⁺`. -/
theorem omega_not_tendsto_atTop {a : ℕ → ℝ} {q₀ : ℝ} (hq₀ : 1 < q₀)
    (hsum : Summable fun k => qIntBal q₀ k ^ 2 * a k ^ 2) :
    ¬ Tendsto (omega a) (𝓝[>] 1) atTop := by
  intro h
  have hev : ∀ᶠ q in 𝓝[>] (1 : ℝ), omega a q₀ < omega a q ∧ q ∈ Ioc 1 q₀ :=
    (h.eventually (eventually_gt_atTop (omega a q₀))).and (Ioc_mem_nhdsGT hq₀)
  obtain ⟨q, hlt, hq1, hqq₀⟩ := hev.exists
  exact absurd (omega_mono hq1 hqq₀ hsum).2 (not_le.mpr hlt)

end QOU.FluidDynamics.EnstrophyOrderParameter
