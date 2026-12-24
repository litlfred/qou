import QOU.Transcendental.MathlibExt.NumberFieldComparison.SiegelSetMono

/-!
# The comparison theorem for groups commensurable with `GL_N` of a ring of integers, step 2 of 4: `SiegelCover.exists_finset`

The overview is in `QOU.Transcendental.MathlibExt.NumberFieldComparison`.

Archimedean step: T3 `GeneralLinear.SiegelCover.exists_finset`
-/

namespace MathlibExt.GeneralLinear

open Set MeasureTheory HermitianSquares SmoothForms UnitModulus SquareIntegrableForms
  GramCoordinates EquivariantDecomposition NumberField
open scoped ENNReal

variable (K : Type) [Field K] [NumberField K] (N : ℕ)

variable {K N}

theorem SiegelCover.exists_finset (h : SiegelCover K N) {Γ : Subgroup (GLK K (Fin N))}
    (hΓ : Γ.Commensurable (integerGroup K (Fin N))) :
    ∃ c : ℝ, 0 < c ∧ ∃ F : Finset (GLK K (Fin N)), ∀ x : (PlacePoints K (Fin N))ˣ, ∃ g ∈ Γ,
      ∃ t ∈ F, realEmbedding K N t⁻¹ * (realEmbedding K N g⁻¹ * x) ∈ siegelSet K N c := by
  obtain ⟨c, F, h⟩ := h
  refine ⟨max c 1, one_pos.trans_le (le_max_right _ _),
    CommensurableReduction.exists_finset_cover_hom (realEmbedding K N) hΓ (F := F) fun x => ?_⟩
  obtain ⟨g, hg, t, ht, h⟩ := h x
  exact ⟨g, hg, t, ht, siegelSet_mono (le_max_left _ _) h⟩

end MathlibExt.GeneralLinear
