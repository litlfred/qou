import QOU.Transcendental.BringsSurface.MetallicHierarchyReal.SqrtMetallicPos
import QOU.Transcendental.BringsSurface.MetallicHierarchyReal

/-!
# `MetallicHierarchyReal`, step 3 of 10: `sqrt_metallic_ge`

Split from `QOU.Transcendental.BringsSurface.MetallicHierarchyReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 sqrt_metallic_ge
-/

namespace QOU.AlgebraicSubstrate

open Real

/-- `√(n²+4) ≥ n`. -/
lemma sqrt_metallic_ge (n : ℕ) : (n : ℝ) ≤ Real.sqrt ((n : ℝ) ^ 2 + 4) := by
  have hn : (0 : ℝ) ≤ (n : ℝ) := Nat.cast_nonneg n
  nlinarith [sqrt_sq_metallic n, sqrt_metallic_pos n, hn]

end QOU.AlgebraicSubstrate
