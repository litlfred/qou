import QOU.Transcendental.BringsSurface.MetallicHierarchyReal.MetallicInv
import QOU.Transcendental.BringsSurface.MetallicHierarchyReal

/-!
# `MetallicHierarchyReal`, step 7 of 10: `metallic_one_eq_golden`

Split from `QOU.Transcendental.BringsSurface.MetallicHierarchyReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 metallic_one_eq_golden
-/

namespace QOU.AlgebraicSubstrate

open Real

/-- **Golden is the first rung.** `metallic 1 = φ = (1 + √5)/2`. -/
theorem metallic_one_eq_golden : metallic 1 = (1 + Real.sqrt 5) / 2 := by
  unfold metallic; norm_num

end QOU.AlgebraicSubstrate
