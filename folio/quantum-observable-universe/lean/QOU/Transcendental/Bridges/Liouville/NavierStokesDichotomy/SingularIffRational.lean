import QOU.Transcendental.Bridges.Liouville.NavierStokesDichotomy.SingularIffIsAlgebraic
import QOU.FluidDynamics.ns_obstruction_tower
import QOU.Transcendental.Bridges.Liouville.DigitTowerValue

/-!
# `NavierStokesDichotomy`, step 3 of 3: `singular_iff_rational`

Split from `QOU.Transcendental.Bridges.Liouville.NavierStokesDichotomy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 singular_iff_rational
-/


namespace QOU.Transcendental.Bridges.Liouville.NavierStokesDichotomy

open QOU.FluidDynamics QOU.Core.DigitTower
open QOU.Transcendental.Bridges.Liouville.DigitTowerValue
variable {R : Type*} [CommRing R] [DecidableEq R] [ctx : NsObstructionTowerContext R]


theorem singular_iff_rational :
    ctx.is_NS_singular ↔ ∃ q : ℚ, nsNumber R = q :=
  singular_iff_isAlgebraic.trans (isAlgebraic_iff_exists_rat _)


end QOU.Transcendental.Bridges.Liouville.NavierStokesDichotomy
