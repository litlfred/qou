import QOU.Transcendental.MathlibExt.SmoothVectorsDense.MeasurableEmbeddingVal

/-!
# The smooth vectors of a representation are dense, step 3 of 8: `continuousOn_orbit`

The overview is in `QOU.Transcendental.MathlibExt.SmoothVectorsDense`.

Archimedean step: T3 `SmoothVectors.continuousOn_orbit`
-/

namespace MathlibExt.SmoothVectors

open Set Function MeasureTheory
open scoped ContDiff Topology Convolution

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [NormedSpace ℝ H] {π : Aˣ →* (H →L[ℝ] H)} [MeasurableSpace A] [BorelSpace A]

variable (π) in
/-- The mean of an orbit with a weight. -/
noncomputable def smoothing (l : Measure Aˣ) (f : A → ℝ) (v : H) : H := ∫ w : Aˣ, f w • π w v ∂l

variable {l : Measure Aˣ} {f : A → ℝ} {K : Set A}

omit [NormedAlgebra ℝ A] [MeasurableSpace A] [BorelSpace A] in
theorem continuousOn_orbit (hπ : ∀ v, Continuous fun g => π g v) (v : H) :
    ContinuousOn (orbit π v) {x | IsUnit x} := by
  rintro x ⟨g, rfl⟩
  refine ContinuousAt.continuousWithinAt ?_
  rw [← (Units.isOpenEmbedding_val (R := A)).continuousAt_iff]
  refine (hπ v).continuousAt.congr (Filter.Eventually.of_forall fun w => ?_)
  exact (orbit_coe π v w).symm

end MathlibExt.SmoothVectors
