import QOU.Transcendental.Nuclear.EigenphaseQuantization

/-!
# `EigenphaseQuantization`, step 2 of 6: `cos_rung_lt_of_base_short_ladder`

Split from `QOU.Transcendental.Nuclear.EigenphaseQuantization` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cos_rung_lt_of_base_short_ladder
-/

set_option autoImplicit false

namespace QOU.QBeta.EigenphaseQuantization

open Real

/-- The same statement with the damping factor written as `1 - u^2`, the shape
the committed ladder actually uses at `c₂ = -1`. -/
theorem cos_rung_lt_of_base_short_ladder
    {Qbase Qtarget u α : ℝ}
    (hQ : 0 < Qbase) (hu : u ^ 2 < 1)
    (hshort : Qbase * (1 - u ^ 2) < Qtarget) :
    Qbase * Real.cos α * (1 - u ^ 2) < Qtarget :=
  cos_rung_lt_of_base_short hQ (by linarith) hshort

end QOU.QBeta.EigenphaseQuantization
