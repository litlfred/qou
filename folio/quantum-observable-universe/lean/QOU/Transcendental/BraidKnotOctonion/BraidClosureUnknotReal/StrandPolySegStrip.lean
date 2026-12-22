import QOU.Transcendental.BraidKnotOctonion.BraidClosureUnknotReal.StrandPolyLt

/-!
# `BraidClosureUnknotReal`, step 4 of 12: `strandPoly_seg_strip`

Split from `QOU.Transcendental.BraidKnotOctonion.BraidClosureUnknotReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.BraidClosureUnknotReal`. Names and namespaces are unchanged.

Archimedean step: `strandPoly_seg_strip`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
namespace GeomBraid
open Set
section strand
variable (m : ℕ) (a : ℝ) (S : ℕ → ℝ × ℝ)
variable {m a S}

lemma strandPoly_seg_strip (i : Fin ((strandPoly m a S).n + 1)) (hi : i.val < 2 * m) (u : ℝ) :
    (strandPoly m a S).seg i u = ![((i : ℕ) + u) / 2,
      (1 - u) * (S i).1 + u * (sYZ m a S (i + 1)).1,
      (1 - u) * (S i).2 + u * (sYZ m a S (i + 1)).2] := by
  have hn : ((strandPoly m a S).next i).val = i.val + 1 := by
    rw [Polygon.next_val, if_neg (by show ¬ i.val = 2 * m + 4; omega)]
  simp only [Polygon.seg, strandPoly_v, hn]
  unfold sVert sYZ
  rw [if_pos hi]
  by_cases h1 : i.val + 1 < 2 * m
  · rw [if_pos h1, if_pos h1]
    ext j; (fin_cases j <;> simp); ring
  · rw [if_neg h1, if_neg h1]
    have e : i.val + 1 - 2 * m = 0 := by omega
    have e' : ((i.val : ℕ) : ℝ) + 1 = 2 * m := by exact_mod_cast (by omega : i.val + 1 = 2 * m)
    have hm' : (m : ℝ) = (((i.val : ℕ) : ℝ) + 1) / 2 := by linarith
    rw [e]
    ext j; (fin_cases j <;> simp [closureRect, hm']); ring

end strand
end GeomBraid
end QOU.MathlibExt.PL
