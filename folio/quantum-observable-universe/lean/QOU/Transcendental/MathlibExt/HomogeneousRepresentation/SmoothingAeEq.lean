import QOU.Transcendental.MathlibExt.HomogeneousRepresentation.ContinuousRepUnits

/-!
# The representation of a group on `Lᵖ` of a homogeneous space, step 17 of 19: `smoothing_ae_eq`

The overview is in `QOU.Transcendental.MathlibExt.HomogeneousRepresentation`.

Archimedean step: T3 `HomogeneousRepresentation.smoothing_ae_eq`
-/

set_option autoImplicit false

namespace MathlibExt.HomogeneousRepresentation

open MeasureTheory Set Function SmoothVectors
open scoped ENNReal ContDiff Topology

variable {A Y E : Type*} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A]
variable [CompleteSpace A] [MeasurableSpace A] [BorelSpace A]
variable [TopologicalSpace Y] [MeasurableSpace Y] [BorelSpace Y] [SecondCountableTopology Y]
variable [R1Space Y] [MulAction Aˣ Y] [ContinuousSMul Aˣ Y] [MeasurableSMul Aˣ Y] {ν : Measure Y}
variable [IsFiniteMeasure ν] [ν.InnerRegularCompactLTTop]
variable [SMulInvariantMeasure Aˣ Y ν] [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
variable {p : ℝ≥0∞} [Fact (1 ≤ p)] [Fact (p ≠ ⊤)] {l : Measure Aˣ} [l.IsMulLeftInvariant]
variable [IsFiniteMeasureOnCompacts l] {y₀ : Y} {f : A → ℝ} {K : Set A}

/-- **The smoothed vector is represented by a smooth function.** -/
theorem smoothing_ae_eq (hf : Continuous f) (hK : IsCompact K) (hKu : K ⊆ {x | IsUnit x})
    (hfK : ∀ x, x ∉ K → f x = 0) (F : Lp E p ν) :
    ∀ᵐ y ∂ν, ∀ a : Aˣ, a • y₀ = y →
      (smoothing (rep Aˣ E ν p) l f F : Lp E p ν) y = meanFun l f F y₀ a := by
  have : ProperSpace A := FiniteDimensional.proper_real A
  have hemb := Units.isOpenEmbedding_val (R := A)
  have : LocallyCompactSpace Aˣ := hemb.locallyCompactSpace
  have : SecondCountableTopology Aˣ := hemb.isEmbedding.secondCountableTopology
  have hπ : ∀ F : Lp E p ν, Continuous fun g => rep Aˣ E ν p g F := continuous_rep_units
  have hi := integrable_smul_apply (π := rep Aˣ E ν p) (l := l) hπ F hf hK hKu hfK
  have hφ : Integrable (fun w : Aˣ => f w) l :=
    (hf.comp Units.continuous_val).integrable_of_hasCompactSupport
      (HasCompactSupport.intro (hemb.isInducing.isCompact_preimage' hK fun x hx => hKu hx)
        fun w hw => hfK w hw)
  filter_upwards [integral_smul_rep_ae_eq (c := id) measurable_id hφ F hi] with y ⟨_, h⟩ a ha
  rw [meanFun_coe, ha]
  exact h

end MathlibExt.HomogeneousRepresentation
