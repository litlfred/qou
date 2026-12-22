import QOU.Transcendental.BraidKnotOctonion.BraidClosureUnknotReal

/-!
# `BraidClosureUnknotReal`, step 7 of 12: `strandPoly_isSimple`

Split from `QOU.Transcendental.BraidKnotOctonion.BraidClosureUnknotReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.BraidClosureUnknotReal`. Names and namespaces are unchanged.

Archimedean step: `strandPoly_isSimple`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
namespace GeomBraid
open Set
section strand
variable (m : ℕ) (a : ℝ) (S : ℕ → ℝ × ℝ)
variable {m a S}

theorem strandPoly_isSimple (ha : 1 ≤ a) (hS0 : S 0 = (-a, 0))
    (hSy : ∀ k < 2 * m, (S k).1 ≤ -1) : (strandPoly m a S).IsSimple :=
  (strandPoly m a S).isSimple_of_pieceInjective (strandPoly_pieceInjective ha hS0 hSy)

end strand
end GeomBraid
end QOU.MathlibExt.PL
