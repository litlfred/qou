import QOU.Transcendental.MathlibExt.SmoothVectorsDense.ContDiffOnIntegralTranslate

/-!
# The smooth vectors of a representation are dense, step 4 of 6: `integrable_smul_apply`

The overview is in `QOU.Transcendental.MathlibExt.SmoothVectorsDense`.

Archimedean step: T3 `SmoothVectors.integrable_smul_apply`
-/

namespace MathlibExt.SmoothVectors

open Set Function MeasureTheory UnitsMeasurable
open scoped ContDiff Topology Convolution

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [NormedSpace ℝ H] {π : Aˣ →* (H →L[ℝ] H)} [MeasurableSpace A] [BorelSpace A]

variable {l : Measure Aˣ} {f : A → ℝ} {K : Set A}

omit [NormedAlgebra ℝ A] in
theorem integrable_smul_apply [IsFiniteMeasureOnCompacts l] (hπ : ∀ v, Continuous fun g => π g v)
    (v : H) (hf : Continuous f) (hK : IsCompact K) (hKu : K ⊆ {x | IsUnit x})
    (hfK : ∀ x, x ∉ K → f x = 0) : Integrable (fun w : Aˣ => f w • π w v) l := by
  have := borelSpace_units (A := A)
  refine Continuous.integrable_of_hasCompactSupport
    ((hf.comp Units.continuous_val).smul (hπ v)) ?_
  refine HasCompactSupport.intro ((Units.isOpenEmbedding_val (R := A)).isInducing.isCompact_preimage'
    hK fun x hx => hKu hx) fun w hw => ?_
  rw [hfK w hw, zero_smul]

end MathlibExt.SmoothVectors
