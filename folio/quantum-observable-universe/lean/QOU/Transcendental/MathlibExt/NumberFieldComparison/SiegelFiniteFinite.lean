import QOU.Transcendental.MathlibExt.NumberFieldComparison.SiegelCoverExistsFinset

/-!
# The comparison theorem for groups commensurable with `GL_N` of a ring of integers, step 3 of 4: `SiegelFinite.finite`

The overview is in `QOU.Transcendental.MathlibExt.NumberFieldComparison`.

Archimedean step: T3 `GeneralLinear.SiegelFinite.finite`
-/

namespace MathlibExt.GeneralLinear

open Set MeasureTheory HermitianSquares SmoothForms UnitModulus SquareIntegrableForms
  GramCoordinates EquivariantDecomposition NumberField
open scoped ENNReal

variable (K : Type) [Field K] [NumberField K] (N : ℕ)

variable {K N}

theorem SiegelFinite.finite (h : SiegelFinite K N) {Γ : Subgroup (GLK K (Fin N))}
    (hΓ : Γ.Commensurable (integerGroup K (Fin N))) (c : ℝ) (t t' : GLK K (Fin N)) :
    {γ : Γ | ∃ g : (PlacePoints K (Fin N))ˣ, (realEmbedding K N t)⁻¹ * g ∈ siegelSet K N c ∧
      (realEmbedding K N t')⁻¹ * ((realEmbedding K N).comp Γ.subtype γ⁻¹ * g) ∈
        siegelSet K N c}.Finite := by
  refine Finite.of_finite_image (f := fun γ : Γ => ((γ⁻¹ : Γ) : GLK K (Fin N))) ?_
    fun x _ y _ h => inv_injective (Subtype.ext h)
  refine (CommensurableReduction.finite_meet_hom (realEmbedding K N) hΓ (S := siegelSet K N c)
    (h c) t'⁻¹ t).subset ?_
  rintro _ ⟨γ, ⟨x, h₁, h₂⟩, rfl⟩
  refine ⟨(γ⁻¹).2, _, h₁, ?_⟩
  rw [mul_inv_cancel_left, map_inv]
  exact h₂

end MathlibExt.GeneralLinear
