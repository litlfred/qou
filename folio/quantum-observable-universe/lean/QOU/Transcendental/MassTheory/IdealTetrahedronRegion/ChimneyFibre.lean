import QOU.Transcendental.MassTheory.IdealTetrahedronRegion.ChimneySubsetUpperHalfSpace
import QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure
import QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure.IntegralIoiHemisphereStrictMono

/-!
# `IdealTetrahedronRegion`, step 3 of 4: `chimney_fibre`

Split from `QOU.Transcendental.MassTheory.IdealTetrahedronRegion` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 chimney_fibre
-/


namespace QOU.Archimedean.HyperbolicVolume

open MeasureTheory Set


/-- **The vertical fibre of a chimney is exactly a ray** -- the shape H4-1
integrates.

This is the bridge between H3 and H4: `integral_Ioi_hemisphere` computes
`∫ z in Ioi (√(R² − d²)), z⁻³ = 1/(2(R² − d²))`, and this says that ray IS the
fibre. H4-2 then only has to justify integrating fibrewise (Fubini). -/
theorem chimney_fibre {T : Set (ℝ × ℝ)} {R : ℝ} {p : Fin 3 → ℝ} (hp : (p 0, p 1) ∈ T) :
    (p ∈ chimney T R) ↔ p 2 ∈ Ioi (Real.sqrt (R ^ 2 - (p 0) ^ 2 - (p 1) ^ 2)) := by
  simp only [chimney, Set.mem_setOf_eq, Set.mem_Ioi]
  exact ⟨fun h => h.2, fun h => ⟨hp, h⟩⟩


end QOU.Archimedean.HyperbolicVolume
