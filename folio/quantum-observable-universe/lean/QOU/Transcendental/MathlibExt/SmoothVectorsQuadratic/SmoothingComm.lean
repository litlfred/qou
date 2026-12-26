import QOU.Transcendental.MathlibExt.SmoothVectorsQuadratic.InnerQuadLeft

/-!
# Invariant quadratic elements act on the smooth vectors and commute with the smoothing operators, step 6 of 7: `smoothing_comm`

The overview is in `QOU.Transcendental.MathlibExt.SmoothVectorsQuadratic`.

Archimedean step: T3 `SmoothVectors.smoothing_comm`
-/

namespace MathlibExt.SmoothVectors

open Set Function MeasureTheory
open scoped ContDiff Topology TensorProduct InnerProductSpace

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [InnerProductSpace ℝ H] {π : Aˣ →* (H →L[ℝ] H)}

variable [MeasurableSpace A] [BorelSpace A] {l : Measure Aˣ} {f : A → ℝ} {K : Set A}

/-- An operator on the smooth vectors that has an adjoint on the smooth vectors and commutes with
the group commutes with the smoothing operators. -/
theorem smoothing_comm [FiniteDimensional ℝ A] [CompleteSpace H] [IsFiniteMeasureOnCompacts l]
    (hπc : ∀ v, Continuous fun g => π g v) (hf : Continuous f) (hK : IsCompact K)
    (hKu : K ⊆ {x | IsUnit x}) (hfK : ∀ x, x ∉ K → f x = 0)
    {T T' : Module.End ℝ (smoothVectors π)}
    (hT : ∀ v w : smoothVectors π, ⟪(T v : H), w⟫_ℝ = ⟪(v : H), T' w⟫_ℝ)
    (hTπ : ∀ g v, T (restrict π g v) = restrict π g (T v)) (v : smoothVectors π)
    (hv : smoothing π l f v ∈ smoothVectors π) :
    (T ⟨smoothing π l f v, hv⟩ : H) = smoothing π l f (T v) := by
  refine (dense_smoothVectors hπc).eq_of_inner_left ℝ fun w' hw => ?_
  let w : smoothVectors π := ⟨w', hw⟩
  change ⟪_, (w : H)⟫_ℝ = ⟪_, (w : H)⟫_ℝ
  have h (u u' : H) : ⟪smoothing π l f u, u'⟫_ℝ = ∫ g : Aˣ, f g * ⟪π g u, u'⟫_ℝ ∂l := by
    rw [real_inner_comm, smoothing,
      ← innerSL_apply_apply (𝕜 := ℝ), ← (innerSL ℝ u').integral_comp_comm
        (integrable_smul_apply hπc u hf hK hKu hfK)]
    refine integral_congr_ae (Filter.Eventually.of_forall fun g => ?_)
    change ⟪u', f g • π g u⟫_ℝ = _
    rw [real_inner_smul_right, real_inner_comm]
  rw [hT, h, h]
  refine integral_congr_ae (Filter.Eventually.of_forall fun g => ?_)
  refine congrArg (f g * ·) ?_
  exact (hT (restrict π g v) w).symm.trans
    (congrArg (fun z : smoothVectors π => ⟪(z : H), w⟫_ℝ) (hTπ g v))

end MathlibExt.SmoothVectors
