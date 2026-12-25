import QOU.Transcendental.MathlibExt.FrameIntegral.MeasurableGs

/-!
# Integrals over frames in Gram–Schmidt coordinates, step 3 of 19: `measurable_radius`

The overview is in `QOU.Transcendental.MathlibExt.FrameIntegral`.

Archimedean step: T3 `FrameIntegral.measurable_radius`
-/

namespace MathlibExt.FrameIntegral

open Set MeasureTheory Measure Module StarDot GramCoordinates
open scoped ENNReal InnerProductSpace

variable {𝕜 : Type*} [RCLike 𝕜] {n k : ℕ}

theorem measurable_radius (j : ℕ) :
    Measurable fun v : Fin k → EuclideanSpace 𝕜 (Fin n) => radius v j :=
  ((MeasurableEquiv.toLp 2 (Fin n → 𝕜)).measurable.comp (measurable_gs j)).norm

end MathlibExt.FrameIntegral
