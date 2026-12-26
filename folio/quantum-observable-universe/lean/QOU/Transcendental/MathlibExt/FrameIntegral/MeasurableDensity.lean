import QOU.Transcendental.MathlibExt.FrameIntegral.SnocMemBoundedFrames

/-!
# Integrals over frames in Gram–Schmidt coordinates, step 16 of 19: `measurable_density`

The overview is in `QOU.Transcendental.MathlibExt.FrameIntegral`.

Archimedean step: T3 `FrameIntegral.measurable_density`
-/

namespace MathlibExt.FrameIntegral

open Set MeasureTheory Measure Module StarDot GramCoordinates
open scoped ENNReal InnerProductSpace

variable {𝕜 : Type*} [RCLike 𝕜] {n k : ℕ}

/-- The density of the lengths of the Gram–Schmidt vectors. -/
noncomputable def density (e n k : ℕ) (r : Fin k → ℝ) : ℝ≥0∞ :=
  ∏ j : Fin k, ENNReal.ofReal (r j ^ (e * (n - j) - 1 + e * (k - 1 - j)))

theorem measurable_density (e n k : ℕ) : Measurable (density e n k) :=
  Finset.measurable_prod _ fun j _ => ((measurable_pi_apply j).pow_const _).ennreal_ofReal

end MathlibExt.FrameIntegral
