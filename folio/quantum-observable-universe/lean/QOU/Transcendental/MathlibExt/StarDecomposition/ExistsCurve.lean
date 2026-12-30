import QOU.Transcendental.MathlibExt.StarDecomposition.ContinuousStar

/-!
# Equivariant forms for the units of an algebra with involution, step 3 of 5: `exists_curve`

The overview is in `QOU.Transcendental.MathlibExt.StarDecomposition`.

Archimedean step: T3 `StarDecomposition.exists_curve`
-/

namespace MathlibExt.StarDecomposition

open Set Function MeasureTheory Filter SmoothVectors EquivariantDecomposition CasimirDecomposition
  LieCohomology PositiveTrace
open scoped Topology InnerProductSpace ContDiff

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [StarRing A]
  [StarModule ℝ A] [FiniteDimensional ℝ A]

/-- A skew-adjoint element is the derivative of a curve in the unitary group. -/
theorem exists_curve {x : A} (hx : star x = -x) : ∃ k : ℝ → unitaryUnits A, k 0 = 1 ∧
    HasDerivAt (fun t => ((k t : Aˣ) : A)) x 0 ∧ HasDerivAt (fun t => (↑(k t : Aˣ)⁻¹ : A)) (-x)
        0 := by
  have : ContinuousStar A := continuousStar
  have h (x : A) (t : ℝ) : NormedSpace.exp (t • x) * NormedSpace.exp (t • -x) = 1 := by
    rw [smul_neg, ← NormedSpace.exp_add_of_commute_of_mem_ball (𝕂 := ℝ) (Commute.refl _).neg_right
      (by rw [NormedSpace.expSeries_radius_eq_top]; exact edist_lt_top _ _) (by rw [NormedSpace.expSeries_radius_eq_top]; exact edist_lt_top _ _), add_neg_cancel,
      NormedSpace.exp_zero]
  let u (t : ℝ) : Aˣ := ⟨NormedSpace.exp (t • x), NormedSpace.exp (t • -x), h x t, by
    simpa only [neg_neg] using h (-x) t⟩
  have hd (x : A) : HasDerivAt (fun t : ℝ => NormedSpace.exp (t • x)) x 0 := by
    have h₁ := hasDerivAt_exp_smul_const (𝕂 := ℝ) x (0 : ℝ)
    rwa [zero_smul, NormedSpace.exp_zero, one_mul] at h₁
  refine ⟨fun t => ⟨u t, ?_⟩, ?_, hd x, hd (-x)⟩
  · change star (NormedSpace.exp (t • x)) = NormedSpace.exp (t • -x)
    rw [NormedSpace.star_exp, star_smul, hx, star_trivial]
  · refine Subtype.ext (Units.ext ?_)
    change NormedSpace.exp ((0 : ℝ) • x) = 1
    rw [zero_smul, NormedSpace.exp_zero]

end MathlibExt.StarDecomposition
