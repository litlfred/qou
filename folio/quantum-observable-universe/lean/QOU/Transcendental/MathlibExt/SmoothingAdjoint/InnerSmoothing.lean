import QOU.Transcendental.MathlibExt.SmoothingAdjoint.SmoothingApplyComm

/-!
# The adjoint of a smoothing operator, and vectors that the Lie algebra annihilates, step 5 of 6: `inner_smoothing`

The overview is in `QOU.Transcendental.MathlibExt.SmoothingAdjoint`.

Archimedean step: T3 `SmoothVectors.inner_smoothing`
-/

namespace MathlibExt.SmoothVectors

open Set Function MeasureTheory UnitsMeasurable RingInverseSupport
open scoped ContDiff Topology InnerProductSpace

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [InnerProductSpace ℝ H] {π : Aˣ →* (H →L[ℝ] H)} {f : A → ℝ} {K : Set A} [MeasurableSpace A]
  [BorelSpace A] {l : Measure Aˣ}

omit [NormedAlgebra ℝ A] in
theorem inner_smoothing [IsFiniteMeasureOnCompacts l] [CompleteSpace H]
    (hπc : ∀ v, Continuous fun g => π g v) (hf : Continuous f) (hK : IsCompact K)
    (hKu : K ⊆ {x | IsUnit x}) (hfK : ∀ x, x ∉ K → f x = 0) (v w : H) :
    ⟪w, smoothing π l f v⟫_ℝ = ∫ g : Aˣ, f g * ⟪w, π g v⟫_ℝ ∂l := by
  rw [smoothing, ← innerSL_apply (𝕜 := ℝ), ← (innerSL ℝ w).integral_comp_comm
    (integrable_smul_apply hπc v hf hK hKu hfK)]
  refine integral_congr_ae (Filter.Eventually.of_forall fun g => ?_)
  exact real_inner_smul_right _ _ _

end MathlibExt.SmoothVectors
