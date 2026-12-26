import QOU.Transcendental.MathlibExt.RealizationTopology.CellPointOf

/-!
# RealizationTopology: `finite_cell`

* `finite_cell`: the points of a simplex lie in finitely many cells.

Archimedean step: T3 `finite_cell`
-/

open CategoryTheory Opposite Simplicial Topology

universe u

namespace SSet

open TopCat

variable {K L : SSet.{u}} {n m l : ℕ}

/-- The points of a simplex lie in finitely many cells. -/
theorem finite_cell (x : K _⦋n⦌) : (Set.range fun t => cell (pointOf x t)).Finite := by
  have fin (l : ℕ) : Finite (⦋l⦌ ⟶ ⦋n⦌) := by
    refine Finite.of_injective (fun θ => (θ.toOrderHom : Fin (l + 1) → Fin (n + 1))) ?_
    intro a b h
    exact SimplexCategory.Hom.ext _ _ (OrderHom.ext _ _ h)
  let g (i : Σ l : Fin (n + 1), (⦋l.1⦌ ⟶ ⦋n⦌)) : Σ m : ℕ, K _⦋m⦌ :=
    ⟨_, (K.exists_nonDegenerate (K.map i.2.op x)).choose_spec.choose_spec.choose_spec.choose.1⟩
  refine (Set.finite_range g).subset ?_
  rintro _ ⟨t, rfl⟩
  obtain ⟨l, θ, r, hθ, hr, rfl⟩ := exists_face t
  have : Mono θ := SimplexCategory.mono_iff_injective.mpr hθ
  refine ⟨⟨⟨l, Nat.lt_succ_of_le (SimplexCategory.le_of_mono θ)⟩, θ⟩, ?_⟩
  let h := K.exists_nonDegenerate (K.map θ.op x)
  have e : K.map θ.op x = _ := h.choose_spec.choose_spec.choose_spec.choose_spec
  have hσ : Epi h.choose_spec.choose := h.choose_spec.choose_spec.choose
  change _ = cell (pointOf x (push θ r))
  rw [← pointOf_map, e, pointOf_map, cell_pointOf
    h.choose_spec.choose_spec.choose_spec.choose.2
    (hr.push _ (SimplexCategory.epi_iff_surjective.mp hσ))]

end SSet
