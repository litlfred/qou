import BraidKnotOctonion.Topology.PL.BraidClosure
import BraidKnotOctonion.Topology.PL.BraidClosureUnknot
import QOU.Transcendental.BraidKnotOctonion.UnknotReal.RectDeltaEquivUnknot

/-!
# `BraidClosureUnknotReal`, step 1 of 12: `strandPoly_n`

Split from `QOU.Transcendental.BraidKnotOctonion.BraidClosureUnknotReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.BraidClosureUnknotReal`. Names and namespaces are unchanged.

Archimedean step: `strandPoly_n`
-/

set_option autoImplicit false



namespace QOU.MathlibExt.PL

namespace GeomBraid

open Set

section strand

variable (m : ℕ) (a : ℝ) (S : ℕ → ℝ × ℝ)

noncomputable def sVert (k : ℕ) : R3 :=
  if k < 2 * m then ![(k : ℝ) / 2, (S k).1, (S k).2]
  else ![(closureRect m a (k - 2 * m) 0).1, (closureRect m a (k - 2 * m) 0).2, 0]

noncomputable def sYZ (k : ℕ) : ℝ × ℝ := if k < 2 * m then S k else (-a, 0)

noncomputable def strandPoly : Polygon ℝ R3 := polyOf (N := 2 * m + 2) fun i => sVert m a S i

lemma strandPoly_n : (strandPoly m a S).n = 2 * m + 4 := rfl

end strand
end GeomBraid
end QOU.MathlibExt.PL
