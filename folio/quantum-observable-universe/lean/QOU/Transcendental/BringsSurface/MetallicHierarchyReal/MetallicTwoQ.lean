import QOU.Transcendental.BringsSurface.MetallicHierarchyReal.MetallicSq
import QOU.Transcendental.BringsSurface.MetallicHierarchyReal

/-!
# `MetallicHierarchyReal`, step 9 of 10: `metallic_two_q`

Split from `QOU.Transcendental.BringsSurface.MetallicHierarchyReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 metallic_two_q
-/

namespace QOU.AlgebraicSubstrate

open Real

/-- **Quantum dimension at a metallic ratio.** The Temperley–Lieb loop /
quantum dimension `[2]_q = q + q⁻¹` evaluates to `√(n²+4)` at `q = δ_n`
(golden → `√5`, silver → `√8 = 2√2`). On the unit circle this scalar is
`2cos θ ∈ [−2,2]`; here on the real-metallic ladder it is `√(n²+4) ≥ 2`,
so only `n = 0` (`δ_0 = 1`, value `2`) meets the root-of-unity range — the
algebraic reason golden is the *unique* metallic ratio that is also a
root-of-unity quantum dimension (`φ = 2cos(π/5)`). -/
theorem metallic_two_q (n : ℕ) :
    metallic n + (metallic n)⁻¹ = Real.sqrt ((n : ℝ) ^ 2 + 4) := by
  rw [metallic_inv]; unfold metallic; ring

end QOU.AlgebraicSubstrate
