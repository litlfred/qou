import QOU.Transcendental.MassTheory.CrewPartialTheta.LimitFormula.SectorMono

/-!
# Resurgence of partial theta series: the limit formula at a rational point: `tendsto_all_sectors`

A step of `LimitFormula`.

Archimedean step: T2 tendsto_all_sectors
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem tendsto_all_sectors {F : ℂ → ℂ} {S : ℂ}
    (h : ∀ δ : ℝ, 0 < δ → δ ≤ 1 → Tendsto F (𝓝[sector δ] 0) (𝓝 S)) {δ : ℝ} (hδ : 0 < δ) :
    Tendsto F (𝓝[sector δ] 0) (𝓝 S) :=
  (h (min δ 1) (lt_min hδ one_pos) (min_le_right _ _)).mono_left
    (nhdsWithin_mono _ (sector_mono (min_le_left _ _)))

end MathlibExt.PartialTheta
