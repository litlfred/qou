import QOU.Transcendental.MathlibExt.TopologicalHorn.HornDistEqZero

/-!
# TopologicalHorn: `slide_same`

* `slideCoord`: the coordinates of `slide`.
* `slide`: move a point of the simplex towards the vertex `k`.
* `slide_same`

Archimedean step: T3 `slide_same`
-/

open CategoryTheory Opposite Simplicial NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ} (k : Fin (n + 2))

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

end TopCat
