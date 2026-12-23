import Mathlib.Analysis.Calculus.BumpFunction.FiniteDimension
import Mathlib.Analysis.Convolution
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
import Mathlib.MeasureTheory.Measure.Haar.Basic
import QOU.Transcendental.MathlibExt.SmoothVectors

/-!
# The smooth vectors of a representation are dense, step 1 of 6: `continuousOn_orbit`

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

/-- The group of units has the Borel sets of its topology. -/
instance borelSpace_units {A : Type*} [NormedRing A] [CompleteSpace A] [MeasurableSpace A]
    [BorelSpace A] : BorelSpace Aˣ where
  measurable_eq := by
    rw [(Units.isOpenEmbedding_val (R := A)).isInducing.eq_induced, borel_comap,
      ← BorelSpace.measurable_eq (α := A)]
    rfl

omit [NormedAlgebra ℝ A] [MeasurableSpace A] [BorelSpace A] in
theorem continuousOn_orbit (hπ : ∀ v, Continuous fun g => π g v) (v : H) :
    ContinuousOn (orbit π v) {x | IsUnit x} := by
  rintro x ⟨g, rfl⟩
  refine ContinuousAt.continuousWithinAt ?_
  rw [← (Units.isOpenEmbedding_val (R := A)).continuousAt_iff]
  refine (hπ v).continuousAt.congr (Filter.Eventually.of_forall fun w => ?_)
  exact (orbit_coe π v w).symm

end MathlibExt.SmoothVectors
