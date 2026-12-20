import QOU.Transcendental.BraidKnotOctonion.BraidClosureUnknotReal.StrandPolyV

/-!
# `BraidClosureUnknotReal`, step 3 of 12: `strandPoly_lt`

Split from `QOU.Transcendental.BraidKnotOctonion.BraidClosureUnknotReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.BraidClosureUnknotReal`. Names and namespaces are unchanged.

Archimedean step: `strandPoly_lt`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
namespace GeomBraid
open Set
section strand
variable (m : ℕ) (a : ℝ) (S : ℕ → ℝ × ℝ)
variable {m a S}

lemma strandPoly_lt (i : Fin ((strandPoly m a S).n + 1)) : i.val < 2 * m + 5 := i.isLt

end strand
end GeomBraid
end QOU.MathlibExt.PL
