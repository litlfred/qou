import QOU.Transcendental.FluidDynamics.q_ns_enstrophy_order_parameter.StokesFamilyEq
import QOU.Transcendental.FluidDynamics.q_ns_enstrophy_order_parameter

/-!
# `q_ns_enstrophy_order_parameter`, step 11 of 14: `partA_fails_stokes`

Split from `QOU.Transcendental.FluidDynamics.q_ns_enstrophy_order_parameter` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 partA_fails_stokes
-/

namespace QOU.FluidDynamics.EnstrophyOrderParameter

open Filter Topology Set
open QOU.QInteger

/-- **Part A fails on the Stokes family, for every nonzero `q`-independent
    amplitude sequence with finite enstrophy at some `q₀ > 1`.**  A concrete,
    non-vacuous instance of `partA_fails_for_q_independent_data`. -/
theorem partA_fails_stokes (a : ℕ → ℝ) {q₀ : ℝ} (hq₀ : 1 < q₀)
    (hsum : Summable fun k => qIntBal q₀ k ^ 2 * a k ^ 2) :
    ¬ Tendsto (fun q => @qnsEnstrophy (stokesFamily a q) (stokesFamily a q).v₀)
      (𝓝[>] 1) atTop :=
  partA_fails_for_q_independent_data (stokesFamily a) a
    (fun q hq => by rw [stokesFamily_eq a hq]; rfl)
    (fun q hq k => by rw [stokesFamily_eq a hq]; exact stokesContext_v_hat_v₀ q hq a k)
    hq₀ hsum

end QOU.FluidDynamics.EnstrophyOrderParameter
