import QOU.Transcendental.BraidKnotOctonion.BraidClosureUnknotReal.StrandPolySegStrip

/-!
# `BraidClosureUnknotReal`, step 5 of 12: `mem_segment_of_x`

Split from `QOU.Transcendental.BraidKnotOctonion.BraidClosureUnknotReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.BraidClosureUnknotReal`. Names and namespaces are unchanged.

Archimedean step: `mem_segment_of_x`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
namespace GeomBraid
open Set
section reduce
variable {m : ℕ} {a : ℝ}

lemma mem_segment_of_x {p q r : R3} (h1 : p 1 = q 1) (h1' : r 1 = q 1) (h2 : p 2 = q 2)
    (h2' : r 2 = q 2) (hpq : p 0 ≤ q 0) (hqr : q 0 ≤ r 0) (hpr : p 0 < r 0) :
    q ∈ segment ℝ p r :=
  mem_segment_of_xK h1 h1' h2 h2' hpq hqr hpr

end reduce
end GeomBraid
end QOU.MathlibExt.PL
