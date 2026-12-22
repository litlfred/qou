import QOU.Transcendental.MassTheory.IdealTetrahedronRegion.ChimneyFibre
import QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure
import QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure.IntegralIoiHemisphereStrictMono

/-!
# `IdealTetrahedronRegion`, step 4 of 4: `chimney_nonempty`

Split from `QOU.Transcendental.MassTheory.IdealTetrahedronRegion` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 chimney_nonempty
-/


namespace QOU.Archimedean.HyperbolicVolume

open MeasureTheory Set


/-! ### Non-vacuity

`chimney` over an empty base, or with the floor above every height, would be
empty and every later statement about it vacuous. -/

/-- A point of the base, lifted high enough, is in the chimney -- so a chimney
over a nonempty base is nonempty. -/
theorem chimney_nonempty {T : Set (ℝ × ℝ)} {R : ℝ} (hT : T.Nonempty) :
    (chimney T R).Nonempty := by
  obtain ⟨⟨x, y⟩, hxy⟩ := hT
  refine ⟨![x, y, Real.sqrt (R ^ 2 - x ^ 2 - y ^ 2) + 1], ?_, ?_⟩
  · simpa using hxy
  · simp


end QOU.Archimedean.HyperbolicVolume
