import QOU.Transcendental.BraidKnotOctonion.BraidClosureUnknotReal.StrandPolyIsSimple

/-!
# `BraidClosureUnknotReal`, step 8 of 12: `flat_rotate`

Split from `QOU.Transcendental.BraidKnotOctonion.BraidClosureUnknotReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.BraidClosureUnknotReal`. Names and namespaces are unchanged.

Archimedean step: `flat_rotate`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
namespace GeomBraid
open Set
section reduce
variable {m : ℕ} {a : ℝ}

lemma flat_rotate (m : ℕ) (a : ℝ) :
    (List.ofFn (strandPoly m a (flatS a)).v).rotate (2 * m + 1) =
      [![(m : ℝ) + a, -a, 0], ![(m : ℝ) + a, a, 0], ![-a, a, 0], ![-a, -a, 0]] ++
        List.ofFn fun j : Fin (2 * m + 1) => flatChain a j := by
  have hv : List.ofFn (strandPoly m a (flatS a)).v =
      List.ofFn (fun i : Fin (2 * m + 5) => sVertK m a (flatSK a) i) := by
    apply List.ext_getElem (by simp [strandPoly_n])
    intro i h1 h2
    simp [strandPoly_v, sVert_eq_sVertK]
  rw [hv]
  exact flat_rotateK m a

end reduce
end GeomBraid
end QOU.MathlibExt.PL
