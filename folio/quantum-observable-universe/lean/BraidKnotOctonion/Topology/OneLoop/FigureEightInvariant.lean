import BraidKnotOctonion.Topology.OneLoop.TriangulationMoveExample

/-!
# The 1-loop invariant of the figure-eight knot, for every triangulation reached by moves

Both shape parameters of the triangulation of the figure-eight knot by two tetrahedra are a root `w`
of `w² - w + 1`. The 1-loop invariant `τ` of Dimofte and Garoufalidis satisfies `4 τ² = -3`, for
every choice of quad types, omitted edge and flattening, and for every ideal triangulation that a
chain of 2–3 and 0–2 moves joins to this one (`CuspedSolution.four_mul_oneLoop_sq_of_fig`). The ring
is any commutative ring in which `2` is invertible.

-- Ref: [dimofte-garoufalidis-2013] arXiv:1202.6268, §§2.6 and 3.1.
-/

set_option autoImplicit false

namespace OneLoopTorsion

open OneLoop

variable {A : Type*} [CommRing A] [Invertible (2 : A)]

/-- **`4 τ² = -3` for the figure-eight knot**, for every triangulation that a chain of moves
joins to the one by two tetrahedra, and for every choice in the definition of `τ`. -/
theorem CuspedSolution.four_mul_oneLoop_sq_of_fig {w : Aˣ} (hw : (w : A) * w - w + 1 = 0)
    {S : CuspedSolution A} (h : Relation.EqvGen CuspedSolution.Move (figSolution hw) S)
    (c : Choice S.tri) (hc : c.loop = S.loop) : 4 * oneLoop S.tri S.shape c ^ 2 = -3 := by
  obtain ⟨u, hu, e⟩ := CuspedSolution.exists_oneLoop_eq h figChoice c rfl hc
  have h2 : 2 * oneLoop figTriangulation (figSolution hw).shape figChoice =
      twiceOneLoop figTriangulation (fun _ => w) (fun _ => 0) 0 figLoop figFlat :=
    mul_invOf_cancel_left' 2 _
  have hs := fig_sq hw
  rw [← h2] at hs
  rw [e]
  change 4 * (u * oneLoop figTriangulation (figSolution hw).shape figChoice) ^ 2 = -3
  linear_combination hs + 4 * oneLoop figTriangulation (figSolution hw).shape figChoice ^ 2 * hu

end OneLoopTorsion
