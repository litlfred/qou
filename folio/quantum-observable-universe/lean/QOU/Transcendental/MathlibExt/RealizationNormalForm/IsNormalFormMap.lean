import QOU.Transcendental.MathlibExt.RealizationNormalForm.Unique

/-!
# RealizationNormalForm: `IsNormalForm.map`

* `IsNormalForm.map`

Archimedean step: T3 `IsNormalForm.map`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open TopCat

variable {K L : SSet.{u}} {n m l : ℕ}

theorem IsNormalForm.map {x : K _⦋n⦌} {t : simplex.{u} l} {α : ⦋l⦌ ⟶ ⦋n⦌} {y : K _⦋m⦌}
    {s : simplex.{u} m} (h : IsNormalForm (K.map α.op x) t y s) : IsNormalForm x (push α t) y s := by
  obtain ⟨d, i, θ, r, σ, a, b, rfl, e, f, rfl⟩ := h
  -- factor `θ ≫ α` as a surjection followed by an injection
  obtain ⟨j, ε, ι, hε, hι, hf⟩ : ∃ (j : ℕ) (ε : ⦋i⦌ ⟶ ⦋j⦌) (ι : ⦋j⦌ ⟶ ⦋n⦌), Epi ε ∧ Mono ι ∧
      ε ≫ ι = θ ≫ α := ⟨(Limits.image (θ ≫ α)).len, Limits.factorThruImage (θ ≫ α),
    Limits.image.ι (θ ≫ α), inferInstance, inferInstance, Limits.image.fac _⟩
  obtain ⟨m₂, σ₂, hσ₂, y₂, hy₂⟩ := K.exists_nonDegenerate (K.map ι.op x)
  have key : K.map θ.op (K.map α.op x) = K.map (ε ≫ σ₂).op y₂ := by
    rw [op_comp, FunctorToTypes.map_comp_apply, ← hy₂, ← FunctorToTypes.map_comp_apply,
      ← FunctorToTypes.map_comp_apply, ← op_comp, ← op_comp, hf]
  have : Epi (ε ≫ σ₂) := epi_comp _ _
  obtain rfl := K.unique_nonDegenerate_dim _ σ ⟨y, d⟩ f (ε ≫ σ₂) y₂ key
  obtain rfl := congrArg Subtype.val
    (K.unique_nonDegenerate_simplex _ σ ⟨y, d⟩ f (ε ≫ σ₂) y₂ key)
  obtain rfl := K.unique_nonDegenerate_map _ σ ⟨y₂.1, d⟩ f (ε ≫ σ₂) y₂ key
  refine ⟨d, j, ι, push ε r, σ₂, SimplexCategory.mono_iff_injective.mp hι,
    b.push ε (SimplexCategory.epi_iff_surjective.mp hε), ?_, hσ₂, hy₂, (push_comp _ _ _).symm⟩
  rw [← push_comp, hf, push_comp]

end SSet
