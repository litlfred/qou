import QOU.Transcendental.MathlibExt.RealizationAttach

/-!
# Horns of the topological simplex

* `TopCat.slide k z u`: move the point `z` of the simplex towards the vertex `k`, by the distance `u`
  or until it meets a face other than the face opposite to `k`.
* `TopCat.exists_horn_filler`: compatible continuous maps on the faces other than the face `k` are the
  restrictions of one continuous map on the simplex.
-/

open CategoryTheory Opposite Simplicial NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ} (k : Fin (n + 2))

/-- The distance of a point to the faces other than the face `k`. -/
noncomputable def hornDist (z : simplex.{u} (n + 1)) : ℝ≥0 :=
  Finset.univ.inf' Finset.univ_nonempty fun i : Fin (n + 1) => z.down.1 (k.succAbove i)

theorem continuous_hornDist : Continuous (hornDist.{u} k) :=
  Continuous.finset_inf'_apply _ fun _ _ => continuous_coord _

theorem hornDist_le (z : simplex.{u} (n + 1)) (i : Fin (n + 1)) :
    hornDist k z ≤ z.down.1 (k.succAbove i) := Finset.inf'_le _ (Finset.mem_univ i)

theorem exists_hornDist (z : simplex.{u} (n + 1)) :
    ∃ i, hornDist k z = z.down.1 (k.succAbove i) := by
  obtain ⟨i, -, h⟩ := Finset.exists_mem_eq_inf' Finset.univ_nonempty
    fun i : Fin (n + 1) => z.down.1 (k.succAbove i)
  exact ⟨i, h⟩

theorem hornDist_eq_zero {z : simplex.{u} (n + 1)} {i : Fin (n + 2)} (hi : i ≠ k)
    (h : z.down.1 i = 0) : hornDist k z = 0 := by
  obtain ⟨j, rfl⟩ := Fin.exists_succAbove_eq hi
  exact le_antisymm (h ▸ hornDist_le k z j) bot_le

/-- The coordinates of `slide`. -/
noncomputable def slideCoord (z : simplex.{u} (n + 1)) (u : ℝ≥0) : Fin (n + 2) → ℝ≥0 :=
  k.insertNth (z.down.1 k + (n + 1) * min u (hornDist k z))
    fun i => z.down.1 (k.succAbove i) - min u (hornDist k z)

/-- Move a point of the simplex towards the vertex `k`. -/
noncomputable def slide (z : simplex.{u} (n + 1)) (u : ℝ≥0) : simplex.{u} (n + 1) :=
  ⟨⟨slideCoord k z u, by
    change ∑ i : Fin (n + 2), slideCoord k z u i = 1
    have h : ∑ i : Fin (n + 2), z.down.1 i = 1 := z.down.2
    rw [Fin.sum_univ_succAbove _ k] at h ⊢
    simp only [slideCoord, Fin.insertNth_apply_same, Fin.insertNth_apply_succAbove]
    refine Eq.trans ?_ h
    rw [add_assoc]
    congr 1
    have e : ((n : ℝ≥0) + 1) * min u (hornDist k z) = ∑ _i : Fin (n + 1), min u (hornDist k z) := by
      simp
    rw [e, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun i _ =>
      add_tsub_cancel_of_le ((min_le_right _ _).trans (hornDist_le k z i))⟩⟩

theorem slide_same (z : simplex.{u} (n + 1)) (u : ℝ≥0) :
    (slide k z u).down.1 k = z.down.1 k + (n + 1) * min u (hornDist k z) := by
  change slideCoord k z u k = _
  rw [slideCoord, Fin.insertNth_apply_same]

theorem slide_succAbove (z : simplex.{u} (n + 1)) (u : ℝ≥0) (i : Fin (n + 1)) :
    (slide k z u).down.1 (k.succAbove i) = z.down.1 (k.succAbove i) - min u (hornDist k z) := by
  change slideCoord k z u (k.succAbove i) = _
  rw [slideCoord, Fin.insertNth_apply_succAbove]

theorem continuous_slide : Continuous fun w : simplex.{u} (n + 1) × ℝ≥0 => slide k w.1 w.2 := by
  refine continuous_uliftUp.comp (Continuous.subtype_mk (continuous_pi fun i => ?_) _)
  have hm : Continuous fun w : simplex.{u} (n + 1) × ℝ≥0 => min w.2 (hornDist k w.1) :=
    continuous_snd.min ((continuous_hornDist k).comp continuous_fst)
  rcases Fin.eq_self_or_eq_succAbove k i with rfl | ⟨j, rfl⟩
  · exact (((continuous_coord _).comp continuous_fst).add (continuous_const.mul hm)).congr
      fun w => (slide_same _ w.1 w.2).symm
  · exact (((continuous_coord _).comp continuous_fst).sub hm).congr
      fun w => (slide_succAbove k w.1 w.2 j).symm

theorem slide_of_min {z : simplex.{u} (n + 1)} {u : ℝ≥0} (h : min u (hornDist k z) = 0) :
    slide k z u = z := hom_ext_coord fun i => by
  rcases Fin.eq_self_or_eq_succAbove k i with rfl | ⟨j, rfl⟩
  · rw [slide_same, h, mul_zero, add_zero]
  · rw [slide_succAbove, h, tsub_zero]

theorem slide_zero (z : simplex.{u} (n + 1)) : slide k z 0 = z := slide_of_min k (min_eq_left bot_le)

/-- The end of the motion lies in the horn. -/
theorem slide_mem (z : simplex.{u} (n + 1)) {u : ℝ≥0} (h : hornDist k z ≤ u) :
    ∃ i, i ≠ k ∧ (slide k z u).down.1 i = 0 := by
  obtain ⟨i, hi⟩ := exists_hornDist k z
  exact ⟨k.succAbove i, Fin.succAbove_ne k i, by rw [slide_succAbove, min_eq_right h, hi, tsub_self]⟩

/-! ### Faces -/

theorem δ_toOrderHom (i : Fin (n + 2)) (j : Fin (n + 1)) :
    (SimplexCategory.δ i).toOrderHom j = i.succAbove j := rfl

theorem push_δ_self (i : Fin (n + 2)) (t : simplex.{u} n) :
    (push (SimplexCategory.δ i) t).down.1 i = 0 := by
  by_contra h
  obtain ⟨j, hj, -⟩ := (push_ne_zero_iff _ t i).mp h
  exact Fin.succAbove_ne i j hj

theorem push_δ_succAbove (i : Fin (n + 2)) (t : simplex.{u} n) (j : Fin (n + 1)) :
    (push (SimplexCategory.δ i) t).down.1 (i.succAbove j) = t.down.1 j :=
  push_mono_apply (SimplexCategory.δ i) (Fin.succAbove_right_injective (p := i)) t j

theorem push_δ_injective (i : Fin (n + 2)) :
    Function.Injective (push.{u} (SimplexCategory.δ i)) := fun s t h => hom_ext_coord fun j => by
  rw [← push_δ_succAbove i s j, h, push_δ_succAbove]

/-- A point of a face, as a point of the simplex of lower dimension. -/
def dropCoord (i : Fin (n + 2)) (z : {z : simplex.{u} (n + 1) // z.down.1 i = 0}) : simplex.{u} n :=
  ⟨⟨fun j => z.1.down.1 (i.succAbove j), by
    change ∑ j, _ = 1
    have h : ∑ i : Fin (n + 2), z.1.down.1 i = 1 := z.1.down.2
    rwa [Fin.sum_univ_succAbove _ i, z.2, zero_add] at h⟩⟩

theorem push_dropCoord (i : Fin (n + 2)) (z : {z : simplex.{u} (n + 1) // z.down.1 i = 0}) :
    push (SimplexCategory.δ i) (dropCoord i z) = z.1 := hom_ext_coord fun l => by
  rcases Fin.eq_self_or_eq_succAbove i l with rfl | ⟨j, rfl⟩
  · rw [push_δ_self, z.2]
  · rw [push_δ_succAbove]; rfl

theorem continuous_dropCoord (i : Fin (n + 2)) : Continuous (dropCoord.{u} i) :=
  continuous_uliftUp.comp (Continuous.subtype_mk (continuous_pi fun _ =>
    (continuous_coord _).comp continuous_subtype_val) _)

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
