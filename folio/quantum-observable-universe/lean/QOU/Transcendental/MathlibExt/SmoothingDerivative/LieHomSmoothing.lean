import QOU.Transcendental.MathlibExt.SmoothingDerivative.ContinuousLieHomApply

/-!
# The Lie algebra action on smoothed vectors, step 2 of 3: `lieHom_smoothing`

The overview is in `QOU.Transcendental.MathlibExt.SmoothingDerivative`.

Archimedean step: T3 `SmoothVectors.lieHom_smoothing`
-/

namespace MathlibExt.SmoothVectors

open Set Function MeasureTheory Filter EquivariantDecomposition
open scoped ContDiff Topology InnerProductSpace

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [InnerProductSpace ℝ H] {π : Aˣ →* (H →L[ℝ] H)}

variable [FiniteDimensional ℝ A] [CompleteSpace H] [MeasurableSpace A] [BorelSpace A]
  {l : Measure Aˣ} [IsFiniteMeasureOnCompacts l] {U : Subgroup Aˣ}

/-- **The Lie algebra acts under the integral** that defines the smoothing of a smooth vector. -/
theorem lieHom_smoothing [l.IsMulLeftInvariant] (hπ : ∀ g v w, ⟪π g v, π g w⟫_ℝ = ⟪v, w⟫_ℝ)
    (hπc : ∀ v, Continuous fun g => π g v) (w : Weight U) (x : A) (v : smoothVectors π) :
    (lieHom π x ⟨smoothing π l w.f v, smoothing_mem hπc _ w.contDiff w.isCompact w.subset w.eq_zero⟩ :
      H) = ∫ g : Aˣ, w.f g • (lieHom π x (restrict π g v) : H) ∂l := by
  refine (dense_smoothVectors hπc).eq_of_inner_left (𝕜 := ℝ) fun u => ?_
  intro hu
  obtain ⟨u, rfl⟩ : ∃ u' : smoothVectors π, (u' : H) = u := ⟨⟨u, hu⟩, rfl⟩
  rw [inner_lieHom_left hπ, real_inner_comm, inner_smoothing hπc w.contDiff.continuous w.isCompact
    w.subset w.eq_zero, ← integral_neg]
  have hi := integrable_smul (l := l) w (continuous_lieHom_apply x v)
  rw [real_inner_comm, ← innerSL_apply_apply (𝕜 := ℝ), ← (innerSL ℝ (u : H)).integral_comp_comm hi]
  refine integral_congr_ae (Eventually.of_forall fun g => ?_)
  change -(w.f g * ⟪(lieHom π x u : H), π g v⟫_ℝ) =
    ⟪(u : H), w.f g • (lieHom π x (restrict π g v) : H)⟫_ℝ
  rw [real_inner_smul_right, show ⟪(lieHom π x u : H), π g v⟫_ℝ = _ from
    inner_lieHom_left hπ x u (restrict π g v), mul_neg, neg_neg]

end MathlibExt.SmoothVectors
