import QOU.Transcendental.Bridges.Liouville.NavierStokesDichotomy
import QOU.FluidDynamics.ns_obstruction_tower
import QOU.Transcendental.Bridges.Liouville.DigitTowerValue

/-!
# `NavierStokesDichotomy`, step 2 of 3: `singular_iff_isAlgebraic`

Split from `QOU.Transcendental.Bridges.Liouville.NavierStokesDichotomy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 singular_iff_isAlgebraic
-/


namespace QOU.Transcendental.Bridges.Liouville.NavierStokesDichotomy

open QOU.FluidDynamics QOU.Core.DigitTower
open QOU.Transcendental.Bridges.Liouville.DigitTowerValue
variable {R : Type*} [CommRing R] [DecidableEq R] [ctx : NsObstructionTowerContext R]


/-- **Internal NS blow-up is algebraicity (rationality).** -/
theorem singular_iff_isAlgebraic :
    ctx.is_NS_singular ↔ IsAlgebraic ℚ (nsNumber R) := by
  have h := (regular_iff_transcendental (R := R)).not
  rw [not_not, Transcendental, not_not] at h
  exact h


end QOU.Transcendental.Bridges.Liouville.NavierStokesDichotomy
