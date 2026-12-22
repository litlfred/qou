import QOU.Transcendental.BraidKnotOctonion.BraidClosureUnknotReal.StrandPolyN

/-!
# `BraidClosureUnknotReal`, step 2 of 12: `strandPoly_v`

Split from `QOU.Transcendental.BraidKnotOctonion.BraidClosureUnknotReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.BraidClosureUnknotReal`. Names and namespaces are unchanged.

Archimedean step: `strandPoly_v`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
namespace GeomBraid
open Set
section strand
variable (m : ℕ) (a : ℝ) (S : ℕ → ℝ × ℝ)

lemma strandPoly_v (i : Fin ((strandPoly m a S).n + 1)) :
    (strandPoly m a S).v i = sVert m a S i := rfl

variable {m a S}

end strand
end GeomBraid
end QOU.MathlibExt.PL
