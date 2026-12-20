import QOU.Transcendental.BraidKnotOctonion.PLDeltaEquiv.DeltaEquivAcrossCornerBirthIcc
import QOU.Transcendental.BraidKnotOctonion.PLPerturb
import QOU.Transcendental.BraidKnotOctonion.PLPerturb.DeltaEquivOfPreconnected
import BraidKnotOctonion.PLSubdivide

/-!
# `PLDeltaEquiv`, step 9 of 10: `GeneralPositionStep.deltaEquiv`

Split from `QOU.Transcendental.BraidKnotOctonion.PLDeltaEquiv` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 GeneralPositionStep.deltaEquiv
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Filter Topology

section Normed

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

namespace PolygonalLink



/-- Every general-position step is a `DeltaEquiv`. -/
theorem GeneralPositionStep.deltaEquiv {L L' : PolygonalLink ℝ E}
    (h : GeneralPositionStep L L') : DeltaEquiv L L' := by
  cases h with
  | @fixedCountIcc a b hab _ _ V hV hreal _ _ hL hL' =>
    haveI : PreconnectedSpace (Icc a b) := Subtype.preconnectedSpace isPreconnected_Icc
    exact deltaEquiv_of_preconnected V hV hreal ⟨a, le_rfl, hab⟩ ⟨b, hab, le_rfl⟩ hL hL'
  | singleMove hm => exact Relation.EqvGen.rel _ _ hm
  | singleMoveRev hm => exact Relation.EqvGen.symm _ _ (Relation.EqvGen.rel _ _ hm)


end PolygonalLink
end Normed
end QOU.MathlibExt.PL
