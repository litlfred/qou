import QOU.Transcendental.MathlibExt.InvariantWeights.ExistsWeight

/-!
# An approximate identity that is invariant under conjugation, step 2 of 3: `norm_integral_sub_le`

The overview is in `QOU.Transcendental.MathlibExt.InvariantWeights`.

Archimedean step: T3 `EquivariantDecomposition.norm_integral_sub_le`
-/

namespace MathlibExt.EquivariantDecomposition

open Set Function MeasureTheory Filter SmoothVectors
open scoped ContDiff Topology

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A]
  [NormedAddCommGroup H] [NormedSpace ℝ H] {U : Subgroup Aˣ}
  [MeasurableSpace A] [BorelSpace A] {l : Measure Aˣ} [FiniteDimensional ℝ A]
  [IsFiniteMeasureOnCompacts l]

omit [FiniteDimensional ℝ A] in
/-- The product of a weight and a continuous function is integrable. -/
theorem integrable_smul (w : Weight U) {h : Aˣ → H} (hh : Continuous h) :
    Integrable (fun g : Aˣ => w.f (g : A) • h g) l := by
  refine Continuous.integrable_of_hasCompactSupport
    ((w.contDiff.continuous.comp Units.continuous_val).smul hh) ?_
  refine HasCompactSupport.intro ((Units.isOpenEmbedding_val (R := A)).isInducing.isCompact_preimage'
    w.isCompact fun x hx => w.subset hx) fun g hg => ?_
  rw [w.eq_zero _ hg, zero_smul]

omit [FiniteDimensional ℝ A] in
/-- The mean of a function for a weight of total mass `1` with small support is near its value at
`1`. -/
theorem norm_integral_sub_le [CompleteSpace H] (w : Weight U) (hw : ∀ x, 0 ≤ w.f x) (hw₁ : ∫ g : Aˣ, w.f g ∂l = 1)
    {h : Aˣ → H} (hh : Continuous h) {ε : ℝ} (hv : ∀ g : Aˣ, (g : A) ∈ w.K → ‖h g - h 1‖ ≤ ε) :
    ‖∫ g : Aˣ, w.f (g : A) • h g ∂l - h 1‖ ≤ ε := by
  have hi : Integrable (fun g : Aˣ => w.f (g : A)) l := by
    have h := integrable_smul (l := l) w (h := fun _ => (1 : ℝ)) continuous_const
    simpa only [smul_eq_mul, mul_one] using h
  have h₁ : ∫ g : Aˣ, w.f (g : A) • h g ∂l - h 1 = ∫ g : Aˣ, w.f (g : A) • (h g - h 1) ∂l := by
    have h₀ : ∫ g : Aˣ, w.f (g : A) • h 1 ∂l = h 1 := by rw [integral_smul_const, hw₁, one_smul]
    refine Eq.trans (congrArg (∫ g : Aˣ, w.f (g : A) • h g ∂l - ·) h₀.symm) ?_
    refine (integral_sub (integrable_smul w hh) (hi.smul_const _)).symm.trans ?_
    exact integral_congr_ae (Eventually.of_forall fun g => (smul_sub _ _ _).symm)
  have h₂ : ∫ g : Aˣ, w.f (g : A) * ε ∂l = ε := by rw [integral_mul_const, hw₁, one_mul]
  rw [h₁, ← h₂]
  refine norm_integral_le_of_norm_le (hi.mul_const ε) (Eventually.of_forall fun g => ?_)
  rw [norm_smul, Real.norm_of_nonneg (hw _)]
  by_cases hg : (g : A) ∈ w.K
  · exact mul_le_mul_of_nonneg_left (hv g hg) (hw _)
  · rw [w.eq_zero _ hg, zero_mul, zero_mul]

end MathlibExt.EquivariantDecomposition
