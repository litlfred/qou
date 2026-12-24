import MathlibExt.MeasurableProducts
import QOU.Transcendental.MathlibExt.GramCoordinates
import QOU.Transcendental.MathlibExt.VectorIntegral

/-!
# Integrals over frames in Gram–Schmidt coordinates, step 1 of 19: `measurable_extend`

The overview is in `QOU.Transcendental.MathlibExt.FrameIntegral`.

Archimedean step: T3 `FrameIntegral.measurable_extend`
-/

namespace MathlibExt.FrameIntegral

open Set MeasureTheory Measure Module StarDot GramCoordinates
open scoped ENNReal InnerProductSpace

variable {𝕜 : Type*} [RCLike 𝕜] {n k : ℕ}

/-- The extension of a family of vectors by zero. -/
def extend (v : Fin k → EuclideanSpace 𝕜 (Fin n)) (j : ℕ) : Fin n → 𝕜 :=
  if h : j < k then WithLp.ofLp (v ⟨j, h⟩) else 0

/-- The Gram–Schmidt vectors. -/
noncomputable def gsVec (v : Fin k → EuclideanSpace 𝕜 (Fin n)) (j : ℕ) : EuclideanSpace 𝕜 (Fin n) :=
  WithLp.toLp 2 (gs (extend v) j)

/-- The lengths of the Gram–Schmidt vectors. -/
noncomputable def radius (v : Fin k → EuclideanSpace 𝕜 (Fin n)) (j : ℕ) : ℝ := ‖gsVec v j‖

/-- The linearly independent frames with Gram–Schmidt coefficients at most `c`. -/
def boundedFrames (𝕜 : Type*) [RCLike 𝕜] (n k : ℕ) (c : ℝ) :
    Set (Fin k → EuclideanSpace 𝕜 (Fin n)) :=
  {v | ∀ j < k, 0 < radius v j ∧ ∀ i < j, ‖coef (gs (extend v) i) (extend v j)‖ ≤ c}

theorem measurable_extend (j : ℕ) :
    Measurable fun v : Fin k → EuclideanSpace 𝕜 (Fin n) => extend v j := by
  by_cases h : j < k
  · simp only [extend, dif_pos h]
    exact (MeasurableEquiv.toLp 2 (Fin n → 𝕜)).symm.measurable.comp (measurable_pi_apply _)
  · simp only [extend, dif_neg h]
    exact measurable_const

end MathlibExt.FrameIntegral
