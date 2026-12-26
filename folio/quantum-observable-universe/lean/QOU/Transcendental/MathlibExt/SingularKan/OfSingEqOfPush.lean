import QOU.Transcendental.MathlibExt.SingularKan.OfSingPt

/-!
# SingularKan: `ofSing_eq_of_push`

* `ofSing_eq_of_push`

Archimedean step: T3 `ofSing_eq_of_push`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ}

theorem ofSing_eq_of_push {Y : TopCat.{u}} (k : Fin (n + 3))
    (y : Fin (n + 3) → (toSSet.obj Y) _⦋n + 1⦌)
    (h : ∀ i j : Fin (n + 2), i ≤ j → i.castSucc ≠ k → j.succ ≠ k →
      (toSSet.obj Y).δ i (y j.succ) = (toSSet.obj Y).δ j (y i.castSucc))
    (i j : Fin (n + 3)) (hi : i ≠ k) (hj : j ≠ k) (s t : simplex.{u} (n + 1))
    (e : push (SimplexCategory.δ i) s = push (SimplexCategory.δ j) t) :
    ofSing (y i) s = ofSing (y j) t := by
  have main (i j : Fin (n + 3)) (hij : i < j) (hi : i ≠ k) (hj : j ≠ k) (s t : simplex.{u} (n + 1))
      (e : push (SimplexCategory.δ i) s = push (SimplexCategory.δ j) t) :
      ofSing (y i) s = ofSing (y j) t := by
    obtain ⟨j, rfl⟩ := Fin.eq_succ_of_ne_zero (Fin.ne_zero_of_lt hij)
    obtain ⟨i, rfl⟩ := Fin.exists_castSucc_eq.mpr (Fin.ne_last_of_lt hij)
    have hij := Fin.castSucc_lt_succ_iff.mp hij
    have ht : t.down.1 i = 0 := by
      rw [← push_δ_succAbove j.succ t i, ← e,
        Fin.succAbove_of_castSucc_lt _ _ (Fin.castSucc_lt_succ_iff.mpr hij), push_δ_self]
    let w := dropCoord i ⟨t, ht⟩
    have hw : push (SimplexCategory.δ i) w = t := push_dropCoord i ⟨t, ht⟩
    have hw' : push (SimplexCategory.δ j) w = s := by
      refine push_δ_injective i.castSucc ?_
      rw [e, ← hw, ← push_comp, ← push_comp, SimplexCategory.δ_comp_δ hij]
    have := congrArg (fun a => ofSing a w) (h i j hij hi hj)
    rw [← hw, ← hw']
    exact this.symm
  rcases lt_trichotomy i j with hij | rfl | hij
  · exact main i j hij hi hj s t e
  · rw [push_δ_injective i e]
  · exact (main j i hij hj hi t s e.symm).symm

end TopCat
