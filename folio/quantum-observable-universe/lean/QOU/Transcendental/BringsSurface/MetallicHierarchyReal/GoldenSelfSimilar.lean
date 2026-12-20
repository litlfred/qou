import QOU.Transcendental.BringsSurface.MetallicHierarchyReal.MetallicTwoQ
import QOU.Transcendental.BringsSurface.MetallicHierarchyReal

/-!
# `MetallicHierarchyReal`, step 10 of 10: `golden_self_similar`

Split from `QOU.Transcendental.BringsSurface.MetallicHierarchyReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 golden_self_similar
-/

namespace QOU.AlgebraicSubstrate

open Real

/-- **Golden self-similarity.** `φ² = φ + 1` — the defining golden identity,
here the `n = 1` case of `metallic_sq`. -/
theorem golden_self_similar : metallic 1 ^ 2 = metallic 1 + 1 := by
  rw [metallic_sq]; push_cast; ring

end QOU.AlgebraicSubstrate
