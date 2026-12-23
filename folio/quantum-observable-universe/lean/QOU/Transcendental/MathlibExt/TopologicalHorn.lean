import QOU.Transcendental.MathlibExt.TopologicalHorn.ContinuousDropCoord

/-!
# Horns of the topological simplex

* `TopCat.slide k z u`: move the point `z` of the simplex towards the vertex `k`, by the distance `u`
  or until it meets a face other than the face opposite to `k`.
* `TopCat.exists_horn_filler`: compatible continuous maps on the faces other than the face `k` are the
  restrictions of one continuous map on the simplex.

Archimedean step: T3 `exists_horn_filler`
-/

open CategoryTheory Opposite Simplicial NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ} (k : Fin (n + 2))

/-- **Compatible maps on the faces other than the face `k` extend to the simplex.** -/
theorem exists_horn_filler {E : Type*} [TopologicalSpace E] (Y : Fin (n + 2) → C(simplex.{u} n, E))
    (hY : ∀ i j, i ≠ k → j ≠ k → ∀ s t,
      push (SimplexCategory.δ i) s = push (SimplexCategory.δ j) t → Y i s = Y j t) :
    ∃ g : C(simplex.{u} (n + 1), E), ∀ i, i ≠ k → ∀ t, g (push (SimplexCategory.δ i) t) = Y i t := by
  let r (z : simplex.{u} (n + 1)) := slide k z (hornDist k z)
  have hr : Continuous r := (continuous_slide k).comp (continuous_id.prodMk (continuous_hornDist k))
  choose c hc h₀ using fun z => slide_mem k z le_rfl
  let g (z : simplex.{u} (n + 1)) : E := Y (c z) (dropCoord (c z) ⟨r z, h₀ z⟩)
  have hg {z : simplex.{u} (n + 1)} {i} (hi : i ≠ k) (h : (r z).down.1 i = 0) :
      g z = Y i (dropCoord i ⟨r z, h⟩) :=
    hY _ _ (hc z) hi _ _ ((push_dropCoord _ _).trans (push_dropCoord i ⟨r z, h⟩).symm)
  let C (j : Fin (n + 1)) : Set (simplex.{u} (n + 1)) := {z | (r z).down.1 (k.succAbove j) = 0}
  have cont : Continuous g := by
    refine (locallyFinite_of_finite C).continuous (Set.eq_univ_of_forall fun z => ?_) (fun j => ?_)
      fun j => ?_
    · obtain ⟨j, hj⟩ := Fin.exists_succAbove_eq (hc z)
      exact Set.mem_iUnion.mpr ⟨j, by change (r z).down.1 _ = 0; rw [hj]; exact h₀ z⟩
    · exact isClosed_singleton.preimage ((continuous_coord _).comp hr)
    · rw [continuousOn_iff_continuous_restrict]
      refine Continuous.congr ((Y (k.succAbove j)).continuous.comp
        ((continuous_dropCoord _).comp (Continuous.subtype_mk (hr.comp continuous_subtype_val)
          fun z => z.2))) fun z => ?_
      exact (hg (Fin.succAbove_ne k j) z.2).symm
  refine ⟨⟨g, cont⟩, fun i hi t => ?_⟩
  have e : r (push (SimplexCategory.δ i) t) = push (SimplexCategory.δ i) t :=
    slide_of_min k (by rw [min_self, hornDist_eq_zero k hi (push_δ_self i t)])
  have h : (r (push (SimplexCategory.δ i) t)).down.1 i = 0 := by rw [e]; exact push_δ_self i t
  refine (hg hi h).trans (congrArg (Y i) (push_δ_injective i ?_))
  rw [push_dropCoord]; exact e

end TopCat
