import QOU.Transcendental.FluidDynamics.q_ns_enstrophy_order_parameter.PartAFailsForQIndependentData
import QOU.Transcendental.FluidDynamics.q_ns_enstrophy_order_parameter

/-!
# `q_ns_enstrophy_order_parameter`, step 9 of 14: `stokesContext_v_hat_v₀`

Split from `QOU.Transcendental.FluidDynamics.q_ns_enstrophy_order_parameter` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 stokesContext_v_hat_v₀
-/

namespace QOU.FluidDynamics.EnstrophyOrderParameter

open Filter Topology Set
open QOU.QInteger

/-- In `stokesContext`, the initial amplitudes are the given `a`, independent of `q`. -/
theorem stokesContext_v_hat_v₀ (q : ℝ) (hq : 1 < q) (a : ℕ → ℝ) (k : ℕ) :
    (stokesContext q hq a).v_hat k (stokesContext q hq a).v₀ = a k := by
  first | rfl | simp [stokesContext] | (unfold stokesContext; simp)

end QOU.FluidDynamics.EnstrophyOrderParameter
