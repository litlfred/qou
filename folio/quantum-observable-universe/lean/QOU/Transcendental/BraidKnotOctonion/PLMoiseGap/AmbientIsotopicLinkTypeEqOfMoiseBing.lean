import QOU.Transcendental.BraidKnotOctonion.PLMoiseGap
import QOU.Transcendental.BraidKnotOctonion.PLC1Bridge
import QOU.Transcendental.BraidKnotOctonion.PLIsotopy

/-!
# `PLMoiseGap`, step 2 of 2: `AmbientIsotopic.linkType_eq_of_moiseBing`

Split from `QOU.Transcendental.BraidKnotOctonion.PLMoiseGap` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 AmbientIsotopic.linkType_eq_of_moiseBing
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

variable (E : Type*) [NormedAddCommGroup E] [InnerProductSpace ℝ E]
variable {E}


/-- **Topologically ambient isotopic links have the same link type**, conditional on `MoiseBing E`
and on PL ⇒ Δ. -/
theorem AmbientIsotopic.linkType_eq_of_moiseBing (hMB : MoiseBing E)
    (hPL : ∀ L L' : PolygonalLink ℝ E, PLAmbientIsotopic L L' → DeltaEquiv L L')
    {L L' : PolygonalLink ℝ E} (h : AmbientIsotopic L L') : L.linkType = L'.linkType :=
  PolygonalLink.linkType_eq_iff.2 (h.deltaEquiv_of_moiseBing hMB hPL)


end QOU.MathlibExt.PL
