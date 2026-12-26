import QOU.Transcendental.MathlibExt.RealizationNormalForm.Push

/-!
# RealizationNormalForm: `exists_face`

* `exists_face`: every point of the simplex lies in the interior of a face.

Archimedean step: T3 `exists_face`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open TopCat

variable {K L : SSet.{u}} {n m l : ℕ}

/-- Every point of the simplex lies in the interior of a face. -/
theorem exists_face (t : simplex.{u} n) : ∃ (m : ℕ) (θ : ⦋m⦌ ⟶ ⦋n⦌) (s : simplex.{u} m),
    Function.Injective θ.toOrderHom ∧ Interior s ∧ push θ s = t := by
  let S : Finset (Fin (n + 1)) := Finset.univ.filter fun i => t.down.1 i ≠ 0
  have sum : ∑ i ∈ S, t.down.1 i = 1 := by
    refine Eq.trans ?_ t.down.2
    exact Finset.sum_filter_ne_zero _
  have hS : S.Nonempty := by
    by_contra h
    rw [Finset.not_nonempty_iff_eq_empty.mp h, Finset.sum_empty] at sum
    exact zero_ne_one sum
  obtain ⟨m, hm⟩ : ∃ m, S.card = m + 1 := ⟨S.card - 1, by have := hS.card_pos; omega⟩
  let e := S.orderEmbOfFin hm
  have he (j) : e j ∈ S := S.orderEmbOfFin_mem hm j
  let θ : ⦋m⦌ ⟶ ⦋n⦌ := SimplexCategory.mkHom e.toOrderHom
  let s : simplex.{u} m := ⟨⟨fun j => t.down.1 (e j), by
    change ∑ j : Fin (m + 1), t.down.1 (e j) = 1
    rw [← sum, ← Finset.image_orderEmbOfFin_univ S hm, Finset.sum_image fun a _ b _ h => e.injective h]⟩⟩
  refine ⟨m, θ, s, e.injective, fun j => (Finset.mem_filter.mp (he j)).2, ?_⟩
  refine hom_ext_coord fun i => ?_
  by_cases hi : t.down.1 i = 0
  · rw [hi]
    by_contra h
    obtain ⟨j, rfl, hj⟩ := (push_ne_zero_iff θ s i).mp h
    exact hj hi
  · have : i ∈ Set.range e := by
      rw [Finset.range_orderEmbOfFin]; exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, hi⟩
    obtain ⟨j, rfl⟩ := this
    exact push_mono_apply θ e.injective s j

end SSet
