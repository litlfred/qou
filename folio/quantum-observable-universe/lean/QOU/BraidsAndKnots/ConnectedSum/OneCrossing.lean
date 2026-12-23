/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.ConnectedSum.ArcFromSplit
import QOU.BraidsAndKnots.ConnectedSum.Unknot
import QOU.BraidsAndKnots.GenBraid.StabIdent

set_option autoImplicit false

/-!
# The closure of one crossing on two strands is the unknot

The word with one crossing on two strands, of either sign, is the stabilisation of the empty word
on one strand, whose closure is the unknot. This is the torus knot `T(2, ±1)`.

* `closureLink_one_crossing` : its closure is the unknot.
* `deltaEquiv_of_isConnectedSum_one_crossing` : a connected sum with it does not change a link.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace GeomBraid

open QOU.BraidKnot QOU.Knot.BraidClosure PolygonalLink

/-- **The closure of `σ` or `σ⁻¹` on two strands is the unknot.** -/
theorem closureLink_one_crossing (b : Bool) :
    DeltaEquiv (closureLink ([⟨0, b⟩] : BraidWord 2)) unknot :=
  Relation.EqvGen.trans _ _ _ (GenBraid.deltaEquiv_closureLink_stabW ([] : BraidWord 1) b)
    closureLink_one_deltaEquiv_unknot

/-- **A connected sum with the closure of one crossing does not change a link type.** -/
theorem deltaEquiv_of_isConnectedSum_one_crossing {L L₁ : PolygonalLink ℝ (Fin 3 → ℝ)} (b : Bool)
    (h : IsConnectedSum L L₁ (closureLink ([⟨0, b⟩] : BraidWord 2))) : DeltaEquiv L L₁ :=
  (h.congr (Relation.EqvGen.refl _) (Relation.EqvGen.refl _)
    (closureLink_one_crossing b)).deltaEquiv_of_unknot

end GeomBraid

end QOU.MathlibExt.PL
