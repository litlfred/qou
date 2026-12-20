import QOU.Transcendental.BraidKnotOctonion.BraidClosureUnknotReal.StrandPolyDeltaEquivUnknot

/-!
# `BraidClosureUnknotReal`, step 10 of 12: `closureComp_eq_strandPoly`

Split from `QOU.Transcendental.BraidKnotOctonion.BraidClosureUnknotReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.BraidClosureUnknotReal`. Names and namespaces are unchanged.

Archimedean step: `closureComp_eq_strandPoly`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
namespace GeomBraid
open Set
section closure
open QOU.BraidKnot QOU.Knot.BraidClosure
variable {n : ℕ} (w : BraidWord n)

theorem closureComp_eq_strandPoly {r : Fin n} (hr : endPerm w r = r) :
    closureComp w r = strandPoly w.length (lvl r) (passS w r) := by
  have hK : (closureComp w r).n = 2 * w.length + 4 := by
    simp only [closureComp, period_eq_one w hr, one_mul, passLen]; omega
  refine Polygon.ext' hK fun i => ?_
  have hi : i.val < passLen w := by
    have h1 := i.isLt; have h2 : (closureComp w r).n + 1 = 2 * w.length + 5 := by omega
    unfold passLen; omega
  simp only [closureComp, compVerts, strandPoly_v, Fin.coe_cast, Nat.div_eq_of_lt hi,
    pow_zero, Equiv.Perm.coe_one, id, Nat.mod_eq_of_lt hi]
  unfold sVert
  split_ifs with h
  · rw [pt_strip w h]
    ext j; fin_cases j <;> simp [passS]
  · rw [pt_arc w h, hr]

end closure
end GeomBraid
end QOU.MathlibExt.PL
