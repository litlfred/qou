import QOU.Transcendental.BraidKnotOctonion.PLDeltaEquiv.GeneralPositionStepDeltaEquiv
import QOU.Transcendental.BraidKnotOctonion.PLPerturb
import QOU.Transcendental.BraidKnotOctonion.PLPerturb.DeltaEquivOfPreconnected
import BraidKnotOctonion.PLSubdivide

/-!
# `PLDeltaEquiv`, step 10 of 10: `deltaEquiv_of_generalPositionChain`

Split from `QOU.Transcendental.BraidKnotOctonion.PLDeltaEquiv` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 deltaEquiv_of_generalPositionChain
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Filter Topology

section Normed

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

namespace PolygonalLink



/-- **Any finite chain of general-position interval evolutions and single-corner births/deaths
implies `DeltaEquiv`.** -/
theorem deltaEquiv_of_generalPositionChain {L L' : PolygonalLink ℝ E}
    (h : Relation.ReflTransGen GeneralPositionStep L L') : DeltaEquiv L L' := by
  induction h with
  | refl => exact Relation.EqvGen.refl _
  | tail _ hstep ih => exact Relation.EqvGen.trans _ _ _ ih hstep.deltaEquiv


end PolygonalLink
end Normed
end QOU.MathlibExt.PL
