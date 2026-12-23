import QOU.Transcendental.MathlibExt.SmoothingAdjoint.ApplyEqOfLieHomEqZero

/-!
# The adjoint of a smoothing operator, and vectors that the Lie algebra annihilates, step 4 of 6: `smoothing_apply_comm`

The overview is in `QOU.Transcendental.MathlibExt.SmoothingAdjoint`.

Archimedean step: T3 `SmoothVectors.smoothing_apply_comm`
-/

namespace MathlibExt.SmoothVectors

open Set Function MeasureTheory UnitsMeasurable RingInverseSupport
open scoped ContDiff Topology InnerProductSpace

section

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [NormedSpace ℝ H] {π : Aˣ →* (H →L[ℝ] H)} {f : A → ℝ} {K : Set A}

variable [MeasurableSpace A] [BorelSpace A] {l : Measure Aˣ}

omit [NormedAlgebra ℝ A] in
/-- A smoothing operator with a weight that is invariant under conjugation by `k` commutes with
`π(k)`. -/
theorem smoothing_apply_comm [IsFiniteMeasureOnCompacts l] [CompleteSpace H]
    [l.IsMulLeftInvariant] [l.IsMulRightInvariant] (hπ : ∀ v, Continuous fun g => π g v)
    (hf : Continuous f) (hK : IsCompact K) (hKu : K ⊆ {x | IsUnit x})
    (hfK : ∀ x, x ∉ K → f x = 0) {k : Aˣ} (hfk : ∀ x : A, f (k * x * ↑k⁻¹) = f x) (v : H) :
    π k (smoothing π l f v) = smoothing π l f (π k v) := by
  have := borelSpace_units (A := A)
  have := measurableEmbedding_val (A := A)
  rw [smoothing, ← (π k).integral_comp_comm (integrable_smul_apply hπ v hf hK hKu hfK), smoothing,
    ← integral_mul_left_eq_self (fun w : Aˣ => f w • π w (π k v)) k,
    ← integral_mul_right_eq_self (fun w : Aˣ => f ↑(k * w) • π (k * w) (π k v)) k⁻¹]
  refine integral_congr_ae (Filter.Eventually.of_forall fun w => ?_)
  change π k (f w • π w v) = f (↑(k * (w * k⁻¹))) • π (k * (w * k⁻¹)) (π k v)
  rw [Units.val_mul, Units.val_mul, ← mul_assoc, hfk, map_smul, ← ContinuousLinearMap.mul_apply,
    ← ContinuousLinearMap.mul_apply, ← map_mul, ← map_mul, mul_assoc, inv_mul_cancel_right]

end

end MathlibExt.SmoothVectors
