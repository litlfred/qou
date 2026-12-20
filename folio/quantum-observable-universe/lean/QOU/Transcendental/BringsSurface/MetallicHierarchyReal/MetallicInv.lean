import QOU.Transcendental.BringsSurface.MetallicHierarchyReal.MetallicPos
import QOU.Transcendental.BringsSurface.MetallicHierarchyReal

/-!
# `MetallicHierarchyReal`, step 6 of 10: `metallic_inv`

Split from `QOU.Transcendental.BringsSurface.MetallicHierarchyReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 metallic_inv
-/

namespace QOU.AlgebraicSubstrate

open Real

/-- **Bar-involution pairing.** `(δ_n)⁻¹ = δ_n − n`, i.e. the involution
`q ↦ q⁻¹` sends the `n`-th metallic ratio to its sub-unit mirror. -/
theorem metallic_inv (n : ℕ) : (metallic n)⁻¹ = metallic n - (n : ℝ) := by
  have hq2 : (metallic n) ^ 2 = (n : ℝ) * metallic n + 1 := by
    unfold metallic; nlinarith [sqrt_sq_metallic n]
  have hpos := metallic_pos n
  field_simp
  nlinarith [hq2]

end QOU.AlgebraicSubstrate
