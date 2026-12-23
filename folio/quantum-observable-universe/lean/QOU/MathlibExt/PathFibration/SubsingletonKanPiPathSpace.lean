import QOU.Transcendental.MathlibExt.PathFibration.PathContraction

/-!
# PathFibration: `subsingleton_kanPi_pathSpace`

* `subsingleton_kanPi_pathSpace`: the path space has trivial homotopy groups.
-/

open CategoryTheory Opposite Simplicial Topology unitInterval NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ} (Y : TopCat.{u}) (y : Y)

variable {Y y}

/-- The path space has trivial homotopy groups. -/
theorem subsingleton_kanPi_pathSpace (n : ℕ) :
    Subsingleton (KanPi (pathVertex (Y := Y) (y := y)) n) := by
  refine ⟨fun a b => ?_⟩
  suffices h : ∀ a : KanPi (pathVertex (Y := Y) (y := y)) n, a = 1 from (h a).trans (h b).symm
  intro a
  obtain ⟨a, rfl⟩ := KanPi.mk_surjective a
  let F := pathContraction (ofSing a.1).hom
  refine Eq.symm ((mk_eq_of_homotopy (a := (1 : Sphere pathVertex n)) (b := a) F
    (fun t => ?_) (fun t => ?_) fun s t i ht => ?_).trans rfl)
  · refine Subtype.ext (DFunLike.ext _ _ fun r => ?_)
    change (ofSing a.1 t).1 (0 * r) = y
    rw [zero_mul]; exact (ofSing a.1 t).2
  · refine Subtype.ext (DFunLike.ext _ _ fun r => ?_)
    change (ofSing a.1 t).1 (1 * r) = _
    rw [one_mul]
  · refine Subtype.ext (DFunLike.ext _ _ fun r => ?_)
    have h := congrArg (fun b => ofSing b (dropCoord i ⟨t, ht⟩)) (a.2 i)
    have h : ofSing a.1 (push (SimplexCategory.δ i) (dropCoord i ⟨t, ht⟩)) = constPath Y y := h
    rw [push_dropCoord] at h
    change (ofSing a.1 t).1 (s * r) = y
    rw [h]; rfl

end TopCat
