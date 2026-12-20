import QOU.Transcendental.BraidKnotOctonion.KashaevCSigma

/-!
# `KashaevCSigma`, step 2 of 8: `stirling_mul_gaussWidth`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevCSigma` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 stirling_mul_gaussWidth
-/

namespace QOU.Knot.FigureEightVolume

open Real

/-- **The link back to the analysis.**  Step 7's Stirling factor `2N sin θ`
times steps 12–19's Gaussian width `√(π/a)` at `a = π|cot θ|/N` is exactly
`c_σ(θ)·N^{3/2}`. -/
theorem stirling_mul_gaussWidth {θ N : ℝ} (hcot : Real.cos θ / Real.sin θ ≠ 0)
    (hN : 0 < N) :
    (2 * N * Real.sin θ)
        * Real.sqrt (π / (π * |Real.cos θ / Real.sin θ| / N))
      = cSigma θ * (N * Real.sqrt N) := by
  have hpi := Real.pi_pos
  have habs : 0 < |Real.cos θ / Real.sin θ| := abs_pos.mpr hcot
  have hsq : 0 < Real.sqrt |Real.cos θ / Real.sin θ| := Real.sqrt_pos.mpr habs
  have hsimp : π / (π * |Real.cos θ / Real.sin θ| / N)
      = N / |Real.cos θ / Real.sin θ| := by
    field_simp
  rw [hsimp, Real.sqrt_div hN.le]
  unfold cSigma
  field_simp

end QOU.Knot.FigureEightVolume
