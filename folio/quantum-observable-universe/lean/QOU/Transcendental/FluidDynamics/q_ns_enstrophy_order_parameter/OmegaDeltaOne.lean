import QOU.Transcendental.FluidDynamics.q_ns_enstrophy_order_parameter.PartAFailsStokes
import QOU.Transcendental.FluidDynamics.q_ns_enstrophy_order_parameter

/-!
# `q_ns_enstrophy_order_parameter`, step 12 of 14: `omega_delta_one`

Split from `QOU.Transcendental.FluidDynamics.q_ns_enstrophy_order_parameter` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 omega_delta_one
-/

namespace QOU.FluidDynamics.EnstrophyOrderParameter

open Filter Topology Set
open QOU.QInteger

/-- A concrete nonzero datum: `a = δ_{k,1}` has `Ω(q) = 1` for every `q > 1`,
    a constant, so certainly not divergent. -/
theorem omega_delta_one (q : ℝ) (hq : 1 < q) :
    omega (fun k => if k = 1 then 1 else 0) q = 1 := by
  rw [omega_single 1 q hq]; norm_num

end QOU.FluidDynamics.EnstrophyOrderParameter
