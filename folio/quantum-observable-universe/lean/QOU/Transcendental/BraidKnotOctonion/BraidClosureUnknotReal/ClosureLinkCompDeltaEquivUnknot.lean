import QOU.Transcendental.BraidKnotOctonion.BraidClosureUnknotReal.ClosureCompDeltaEquivUnknot

/-!
# `BraidClosureUnknotReal`, step 12 of 12: `closureLink_comp_deltaEquiv_unknot`

Split from `QOU.Transcendental.BraidKnotOctonion.BraidClosureUnknotReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.BraidClosureUnknotReal`. Names and namespaces are unchanged.

Archimedean step: `closureLink_comp_deltaEquiv_unknot`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
namespace GeomBraid
open Set
section closure
open QOU.BraidKnot QOU.Knot.BraidClosure
variable {n : ℕ} (w : BraidWord n)

theorem closureLink_comp_deltaEquiv_unknot (c : Fin (reps w).card)
    (hr : endPerm w (repOf w c) = repOf w c) :
    DeltaEquiv (PolygonalLink.single ((closureLink w).comp c) ((closureLink w).simple c))
      unknot :=
  closureComp_deltaEquiv_unknot w hr

end closure

end GeomBraid

end QOU.MathlibExt.PL


