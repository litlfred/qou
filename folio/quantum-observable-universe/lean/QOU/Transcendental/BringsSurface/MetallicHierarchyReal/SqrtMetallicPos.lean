import QOU.Transcendental.BringsSurface.MetallicHierarchyReal

/-!
# `MetallicHierarchyReal`, step 2 of 10: `sqrt_metallic_pos`

Split from `QOU.Transcendental.BringsSurface.MetallicHierarchyReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 sqrt_metallic_pos
-/

namespace QOU.AlgebraicSubstrate

open Real

lemma sqrt_metallic_pos (n : ℕ) : 0 < Real.sqrt ((n : ℝ) ^ 2 + 4) :=
  Real.sqrt_pos.mpr (by positivity)

end QOU.AlgebraicSubstrate
