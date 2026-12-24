import QOU.Transcendental.MathlibExt.IndiscreteSeparation.SumCoordsPush

/-!
# IndiscreteSeparation: `stepSum_push`

* `stepSum_push`

Archimedean step: T3 `stepSum_push`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open TopCat

variable {K : SSet.{u}} {n m : ℕ}

variable {D : Type u}

theorem stepSum_push (W : D → ℝ → ℝ) (θ : ⦋m⦌ ⟶ ⦋n⦌) (v : Fin (n + 1) → D) (t : simplex.{u} m) :
    stepSum W (v ∘ θ.toOrderHom) (coords t) = stepSum W v (coords (push θ t)) := by
  have low (S : Finset (Fin (n + 1))) (hS : IsLowerSet (S : Set (Fin (n + 1)))) : IsLowerSet
      ((Finset.univ.filter fun j : Fin (m + 1) => θ.toOrderHom j ∈ S : Finset (Fin (m + 1))) :
        Set (Fin (m + 1))) := by
    intro x y h hx
    have hx' := (Finset.mem_filter.mp (Finset.mem_coe.mp hx)).2
    exact Finset.mem_coe.mpr (Finset.mem_filter.mpr
      ⟨Finset.mem_univ _, hS (θ.toOrderHom.monotone h) hx'⟩)
  unfold stepSum
  rw [← Finset.sum_fiberwise Finset.univ (fun j => θ.toOrderHom j)]
  refine Finset.sum_congr rfl fun i _ => ?_
  let G := W (v i)
  have e : ∑ j ∈ Finset.univ.filter (fun j => θ.toOrderHom j = i),
      (W ((v ∘ θ.toOrderHom) j) (stepEnd (coords t) j) -
        W ((v ∘ θ.toOrderHom) j) (stepStart (coords t) j)) =
      ∑ j ∈ Finset.univ.filter (fun j => θ.toOrderHom j = i),
        (G (stepEnd (coords t) j) - G (stepStart (coords t) j)) :=
    Finset.sum_congr rfl fun j hj => by
      have h : θ.toOrderHom j = i := (Finset.mem_filter.mp hj).2
      rw [Function.comp_apply, h]
  have a := sum_increment (coords t) G _ (low (Finset.Iic i) (by simpa using isLowerSet_Iic i))
  have b := sum_increment (coords t) G _ (low (Finset.Iio i) (by simpa using isLowerSet_Iio i))
  rw [← sum_coords_push] at a b
  have c : ∑ j ∈ Finset.univ.filter (fun j => θ.toOrderHom j ∈ Finset.Iic i),
      (G (stepEnd (coords t) j) - G (stepStart (coords t) j)) =
      ∑ j ∈ Finset.univ.filter (fun j => θ.toOrderHom j ∈ Finset.Iio i),
        (G (stepEnd (coords t) j) - G (stepStart (coords t) j)) +
      ∑ j ∈ Finset.univ.filter (fun j => θ.toOrderHom j = i),
        (G (stepEnd (coords t) j) - G (stepStart (coords t) j)) := by
    rw [← Finset.sum_union (Finset.disjoint_filter.mpr fun j _ h h' =>
      (Finset.mem_Iio.mp h).ne h')]
    refine Finset.sum_congr ?_ fun _ _ => rfl
    ext j
    simp [le_iff_lt_or_eq]
  rw [e]
  have aux {x y z w : ℝ} (h : x - z = y - z + w) : w = x - y := by linarith
  exact aux (a.symm.trans (c.trans (congrArg (· + _) b)))

end SSet
