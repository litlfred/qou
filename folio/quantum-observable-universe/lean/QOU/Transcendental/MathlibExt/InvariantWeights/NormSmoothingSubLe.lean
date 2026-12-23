import QOU.Transcendental.MathlibExt.InvariantWeights.ExistsWeight

/-!
# An approximate identity that is invariant under conjugation, step 2 of 3: `norm_smoothing_sub_le`

The overview is in `QOU.Transcendental.MathlibExt.InvariantWeights`.

Archimedean step: T3 `EquivariantDecomposition.norm_smoothing_sub_le`
-/

namespace MathlibExt.EquivariantDecomposition

open Set Function MeasureTheory Filter UnitsMeasurable SmoothVectors
open scoped ContDiff Topology

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A]
  [NormedAddCommGroup H] [NormedSpace ℝ H] {π : Aˣ →* (H →L[ℝ] H)} {U : Subgroup Aˣ}
  [MeasurableSpace A] [BorelSpace A] {l : Measure Aˣ} [FiniteDimensional ℝ A]
  [IsFiniteMeasureOnCompacts l]

omit [FiniteDimensional ℝ A] in
/-- A weight of total mass `1` with small support moves a vector little. -/
theorem norm_smoothing_sub_le [CompleteSpace H] (hπc : ∀ v, Continuous fun g => π g v)
    (w : Weight U) (hw : ∀ x, 0 ≤ w.f x) (hw₁ : ∫ g : Aˣ, w.f g ∂l = 1) {v : H} {ε : ℝ}
    (hv : ∀ g : Aˣ, (g : A) ∈ w.K → ‖π g v - v‖ ≤ ε) : ‖smoothing π l w.f v - v‖ ≤ ε := by
  have := borelSpace_units (A := A)
  have hi : Integrable (fun g : Aˣ => w.f (g : A)) l :=
    (w.contDiff.continuous.comp Units.continuous_val).integrable_of_hasCompactSupport
      (HasCompactSupport.intro ((Units.isOpenEmbedding_val (R := A)).isInducing.isCompact_preimage'
        w.isCompact fun x hx => w.subset hx) fun g hg => w.eq_zero g hg)
  have h₁ : smoothing π l w.f v - v = ∫ g : Aˣ, w.f (g : A) • (π g v - v) ∂l := by
    have h : ∫ g : Aˣ, w.f (g : A) • v ∂l = v := by rw [integral_smul_const, hw₁, one_smul]
    refine Eq.trans (congrArg (smoothing π l w.f v - ·) h.symm) ?_
    refine (integral_sub (integrable_smul_apply hπc v w.contDiff.continuous w.isCompact w.subset
      w.eq_zero) (hi.smul_const v)).symm.trans ?_
    exact integral_congr_ae (Eventually.of_forall fun g => (smul_sub _ _ _).symm)
  have h₂ : ∫ g : Aˣ, w.f (g : A) * ε ∂l = ε := by rw [integral_mul_const, hw₁, one_mul]
  rw [h₁, ← h₂]
  refine norm_integral_le_of_norm_le (hi.mul_const ε) (Eventually.of_forall fun g => ?_)
  rw [norm_smul, Real.norm_of_nonneg (hw _)]
  by_cases hg : (g : A) ∈ w.K
  · exact mul_le_mul_of_nonneg_left (hv g hg) (hw _)
  · rw [w.eq_zero _ hg, zero_mul, zero_mul]

end MathlibExt.EquivariantDecomposition
