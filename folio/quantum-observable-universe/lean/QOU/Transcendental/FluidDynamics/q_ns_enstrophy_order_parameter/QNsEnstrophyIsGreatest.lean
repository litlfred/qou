import QOU.Transcendental.FluidDynamics.q_ns_enstrophy_order_parameter.QNsEnstrophyLeInitial
import QOU.Transcendental.FluidDynamics.q_ns_enstrophy_order_parameter

/-!
# `q_ns_enstrophy_order_parameter`, step 7 of 14: `q_ns_enstrophy_isGreatest`

Split from `QOU.Transcendental.FluidDynamics.q_ns_enstrophy_order_parameter` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 q_ns_enstrophy_isGreatest
-/

namespace QOU.FluidDynamics.EnstrophyOrderParameter

open Filter Topology Set
open QOU.QInteger

/-- **`Ω(q)` is attained at `t = 0`.**  The set of enstrophies along the
    solution, over `t ≥ 0`, has greatest element the initial enstrophy; so the
    supremum in the definition of `Ω(q)` is the initial enstrophy.
    Transfer-free flows only. -/
theorem q_ns_enstrophy_isGreatest [ctx : QNsWellposednessContext]
    (sol : ℝ → ctx.Velocity × ctx.Pressure) (hsol : ctx.IsSolution sol)
    (hnt : ∀ k s, 0 ≤ s → ctx.transfer k (fun s => (sol s).1) s ≤ 0)
    (hnn : ∀ k t, 0 ≤ t → 0 ≤ ctx.v_hat k (sol t).1)
    (hsum : Summable fun k => ctx.q_int k ^ 2 * ctx.v_hat k ctx.v₀ ^ 2) :
    IsGreatest ((fun t => qnsEnstrophy (sol t).1) '' Ici 0) (qnsEnstrophy ctx.v₀) := by
  refine ⟨⟨0, left_mem_Ici, ?_⟩, ?_⟩
  · simp [ctx.initial_datum sol hsol]
  · rintro _ ⟨t, ht, rfl⟩
    exact (q_ns_enstrophy_le_initial sol hsol hnt hnn hsum t ht).2

end QOU.FluidDynamics.EnstrophyOrderParameter
