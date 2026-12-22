import QOU.Transcendental.FluidDynamics.q_ns_enstrophy_order_parameter.StokesContextVHatV0
import QOU.Transcendental.FluidDynamics.q_ns_enstrophy_order_parameter

/-!
# `q_ns_enstrophy_order_parameter`, step 10 of 14: `stokesFamily_eq`

Split from `QOU.Transcendental.FluidDynamics.q_ns_enstrophy_order_parameter` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 stokesFamily_eq
-/

namespace QOU.FluidDynamics.EnstrophyOrderParameter

open Filter Topology Set
open QOU.QInteger

theorem stokesFamily_eq (a : ℕ → ℝ) {q : ℝ} (hq : 1 < q) :
    stokesFamily a q = stokesContext q hq a := dif_pos hq

end QOU.FluidDynamics.EnstrophyOrderParameter
