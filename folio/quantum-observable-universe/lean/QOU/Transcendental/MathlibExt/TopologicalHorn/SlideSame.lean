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
noncomputable def slideCoord (z : simplex.{u} (n + 1)) (u : ℝ≥0) : Fin (n + 2) → ℝ :=
  k.insertNth (z.down.1 k + (n + 1) * (min u (hornDist k z) : ℝ≥0))
    fun i => z.down.1 (k.succAbove i) - (min u (hornDist k z) : ℝ≥0)

theorem min_hornDist_le (z : simplex.{u} (n + 1)) (u : ℝ≥0) (i : Fin (n + 1)) :
    ((min u (hornDist k z) : ℝ≥0) : ℝ) ≤ z.down.1 (k.succAbove i) :=
  (NNReal.coe_le_coe.mpr (min_le_right _ _)).trans (hornDist_le k z i)

theorem slideCoord_nonneg (z : simplex.{u} (n + 1)) (u : ℝ≥0) (i : Fin (n + 2)) :
    0 ≤ slideCoord k z u i := by
  rcases Fin.eq_self_or_eq_succAbove k i with rfl | ⟨j, rfl⟩
  · rw [slideCoord, Fin.insertNth_apply_same]
    exact add_nonneg (z.down.2 _) (mul_nonneg (by positivity) (NNReal.coe_nonneg _))
  · rw [slideCoord, Fin.insertNth_apply_succAbove]
    exact sub_nonneg.mpr (min_hornDist_le k z u j)

/-- Move a point of the simplex towards the vertex `k`. -/
noncomputable def slide (z : simplex.{u} (n + 1)) (u : ℝ≥0) : simplex.{u} (n + 1) :=
  ofCoords (slideCoord k z u) (slideCoord_nonneg k z u) <| by
    change ∑ i : Fin (n + 2), slideCoord k z u i = 1
    have h : ∑ i : Fin (n + 2), z.down.1 i = 1 := sum_eq_one z
    rw [Fin.sum_univ_succAbove _ k] at h ⊢
    simp only [slideCoord, Fin.insertNth_apply_same, Fin.insertNth_apply_succAbove]
    refine Eq.trans ?_ h
    rw [add_assoc]
    congr 1
    have e : ((n : ℝ) + 1) * (min u (hornDist k z) : ℝ≥0) =
        ∑ _i : Fin (n + 1), ((min u (hornDist k z) : ℝ≥0) : ℝ) := by
      simp
    rw [e, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun i _ => add_sub_cancel _ _

theorem slide_same (z : simplex.{u} (n + 1)) (u : ℝ≥0) :
    (slide k z u).down.1 k = z.down.1 k + (n + 1) * (min u (hornDist k z) : ℝ≥0) := by
  change slideCoord k z u k = _
  rw [slideCoord, Fin.insertNth_apply_same]

end TopCat
