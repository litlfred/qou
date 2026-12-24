import QOU.Transcendental.BraidKnotOctonion.BraidClosureUnknotReal.StrandPolyDeltaEquivUnknot

/-!
# `BraidClosureUnknotReal`, step 3 of 4: `closureComp_deltaEquiv_unknot`

Split from `QOU.Transcendental.BraidKnotOctonion.BraidClosureUnknotReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.BraidClosureUnknotReal`. Names and namespaces are unchanged.

Archimedean step: `closureComp_deltaEquiv_unknot`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
namespace GeomBraid
open Set
section closure
open QOU.BraidKnot QOU.Knot.BraidClosure
variable {n : ℕ} (w : BraidWord n)

theorem closureComp_deltaEquiv_unknot {r : Fin n} (hr : endPerm w r = r) :
    DeltaEquiv (PolygonalLink.single (closureComp w r)
      ((closureComp w r).isSimple_of_pieceInjective (closureComp_pieceInjective w r))) unknot := by
  have ha : 1 ≤ lvl r := one_le_lvl r
  rw [PolygonalLink.single_congr (closureComp_eq_strandPoly w hr) _
    (strandPoly_isSimple ha (passS_zero w r) fun k _ => passS_le w r k)]
  exact strandPoly_deltaEquiv_unknot ha (passS_zero w r) fun k _ => passS_le w r k

end closure
end GeomBraid
end QOU.MathlibExt.PL
