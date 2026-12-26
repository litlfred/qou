import QOU.Transcendental.MathlibExt.SingularLoops.MkArcEq

/-!
# SingularLoops: `arc_surjective`

* `arc_surjective`

Archimedean step: T3 `arc_surjective`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ} {Z : TopCat.{u}} {z : Z}

theorem arc_surjective (a : Sphere (singVertex z) 0) : ∃ γ : Path z z, arc γ = a := by
  have b (t : simplex.{u} 1) (i : Fin 2) (h : t.down.1 i = 0) : ofSing a.1 t = z := by
    have := congrArg (fun b => ofSing b (dropCoord i ⟨t, h⟩)) (a.2 i)
    have : ofSing a.1 (push (SimplexCategory.δ i) (dropCoord i ⟨t, h⟩)) = z := this
    rwa [push_dropCoord] at this
  refine ⟨⟨⟨fun s => ofSing a.1 (segPoint s), (ofSing a.1).hom.continuous.comp continuous_segPoint⟩,
    b _ 0 rfl, b _ 1 (Subtype.ext (sub_self (1 : ℝ)))⟩, Subtype.ext (sing_ext fun t => ?_)⟩
  exact congrArg (ofSing a.1) (segPoint_coordI t)

end TopCat
