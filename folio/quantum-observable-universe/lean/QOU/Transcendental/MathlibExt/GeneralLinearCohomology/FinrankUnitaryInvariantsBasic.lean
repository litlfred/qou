import MathlibExt.LieCohomology.UnitaryFormCount.NormOne
import QOU.Transcendental.MathlibExt.GeneralLinearCohomology.FinrankUnitaryInvariants

/-!
# The number of fixed forms that vanish on the scalars

The forms of `GeneralLinear.finrank_unitaryInvariants` that vanish as soon as one argument is the
identity are the forms on the tangent space of the cone modulo the scalars. Their dimension is given by
`LieCohomology.normOneSeries`.

Archimedean step: T3 `GeneralLinear.finrank_unitaryInvariants_basic`
-/

namespace MathlibExt.GeneralLinear

open LieCohomology HermitianSquares ArchimedeanPlace

variable {ι : Type} [Fintype ι] (𝕜 : ι → Type) [∀ i, RCLike (𝕜 i)] (κ : Type) [Fintype κ]

/-- **The number of fixed forms in degree `n ≤ |κ|` that vanish on the identity.** -/
theorem finrank_unitaryInvariants_basic [Nonempty ι] {F : Type} [NormedAddCommGroup F]
    [NormedSpace ℝ F] [FiniteDimensional ℝ F] {n : ℕ} (h0 : 0 < Fintype.card κ)
    (hn : n ≤ Fintype.card κ) (W : Submodule ℝ (Herm (RealPoints 𝕜 κ) [⋀^Fin n]→ₗ[ℝ] F))
    (hW : ∀ α, α ∈ W ↔ α ∈ unitaryInvariants (RealPoints 𝕜 κ) F n ∧
      ∀ v i, (v i : RealPoints 𝕜 κ) = 1 → α v = 0) :
    Module.Finite ℝ W ∧ Module.finrank ℝ W =
      PowerSeries.coeff n (normOneSeries (realCount ℝ 𝕜) (complexCount ℝ 𝕜) (Fintype.card κ)) *
        Module.finrank ℝ F := by
  have h : basicAlt (commDer ℝ (RealPoints 𝕜 κ)) (unitarySubst ℝ (RealPoints 𝕜 κ))
      (hermOne ℝ (RealPoints 𝕜 κ)) n F = W := Submodule.ext fun α =>
    (and_congr (mem_invAlt_iff α) (forall₂_congr fun v i =>
      imp_congr_left Subtype.ext_iff)).trans (hW α).symm
  rw [← h]
  have hu : IsUnit ((∑ _i : ι, Fintype.card κ : ℕ) : ℝ) :=
    isUnit_iff_ne_zero.mpr (Nat.cast_ne_zero.mpr (Finset.sum_pos (fun _ _ => h0) Finset.univ_nonempty).ne')
  exact finrank_basicAlt_places (fun i => isStarBasis_toBasis (EuclideanSpace.basisFun κ (𝕜 i)))
    (fun i => isPlace_re (𝕜 i)) (realPointsEquiv 𝕜 κ) (fun i => toComplex (𝕜 i)) (fun _ => le_rfl) hu hn F

end MathlibExt.GeneralLinear
