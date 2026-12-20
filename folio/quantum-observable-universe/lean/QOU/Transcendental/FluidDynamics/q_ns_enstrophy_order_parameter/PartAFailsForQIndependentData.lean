import QOU.Transcendental.FluidDynamics.q_ns_enstrophy_order_parameter.QNsEnstrophyIsGreatest
import QOU.Transcendental.FluidDynamics.q_ns_enstrophy_order_parameter

/-!
# `q_ns_enstrophy_order_parameter`, step 8 of 14: `partA_fails_for_q_independent_data`

Split from `QOU.Transcendental.FluidDynamics.q_ns_enstrophy_order_parameter` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 partA_fails_for_q_independent_data
-/

namespace QOU.FluidDynamics.EnstrophyOrderParameter

open Filter Topology Set
open QOU.QInteger

/-- **The initial enstrophy of `q`-independent data stays bounded as
    `q → 1⁺`.**  For transfer-free flows this is the order parameter
    (`q_ns_enstrophy_isGreatest`), so Part A fails for them; for the
    nonlinear flow it is only the `t = 0` value.  Let `C q` be a `QNsWellposednessContext` for each
    `q > 1`, whose quantum integer is the canonical `[k]_q` and whose initial
    amplitudes `|v̂_k(0)| = a_k` do not depend on `q`.  If the initial enstrophy
    is finite at one `q₀ > 1`, the order parameter (which is the initial
    enstrophy, by `q_ns_enstrophy_isGreatest`) does not tend to `+∞` as `q → 1⁺`. -/
theorem partA_fails_for_q_independent_data (C : ℝ → QNsWellposednessContext)
    (a : ℕ → ℝ)
    (hqint : ∀ q, 1 < q → (C q).q_int = fun k => qIntBal q k)
    (hdata : ∀ q, 1 < q → ∀ k, (C q).v_hat k (C q).v₀ = a k)
    {q₀ : ℝ} (hq₀ : 1 < q₀)
    (hsum : Summable fun k => qIntBal q₀ k ^ 2 * a k ^ 2) :
    ¬ Tendsto (fun q => @qnsEnstrophy (C q) (C q).v₀) (𝓝[>] 1) atTop := by
  intro h
  have heq : (fun q => @qnsEnstrophy (C q) (C q).v₀) =ᶠ[𝓝[>] (1 : ℝ)] omega a := by
    filter_upwards [self_mem_nhdsWithin] with q hq
    simp only [qnsEnstrophy, omega, hqint q hq, hdata q hq]
  exact omega_not_tendsto_atTop hq₀ hsum (h.congr' heq)

end QOU.FluidDynamics.EnstrophyOrderParameter
