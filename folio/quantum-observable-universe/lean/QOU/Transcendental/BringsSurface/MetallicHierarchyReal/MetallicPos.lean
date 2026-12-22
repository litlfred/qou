import QOU.Transcendental.BringsSurface.MetallicHierarchyReal.MetallicIffHeckeScalar
import QOU.Transcendental.BringsSurface.MetallicHierarchyReal

/-!
# `MetallicHierarchyReal`, step 5 of 10: `metallic_pos`

Split from `QOU.Transcendental.BringsSurface.MetallicHierarchyReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 metallic_pos
-/

namespace QOU.AlgebraicSubstrate

open Real

/-- `metallic n > 0`. -/
lemma metallic_pos (n : ℕ) : 0 < metallic n := by
  unfold metallic; have := sqrt_metallic_pos n; positivity

end QOU.AlgebraicSubstrate
