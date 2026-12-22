import QOU.Transcendental.BringsSurface.MetallicHierarchyReal.MetallicOneEqGolden
import QOU.Transcendental.BringsSurface.MetallicHierarchyReal

/-!
# `MetallicHierarchyReal`, step 8 of 10: `metallic_sq`

Split from `QOU.Transcendental.BringsSurface.MetallicHierarchyReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 metallic_sq
-/

namespace QOU.AlgebraicSubstrate

open Real

/-- `δ_n` is a root of `x² − n·x − 1 = 0`. -/
lemma metallic_sq (n : ℕ) : (metallic n) ^ 2 = (n : ℝ) * metallic n + 1 := by
  unfold metallic; nlinarith [sqrt_sq_metallic n]

end QOU.AlgebraicSubstrate
