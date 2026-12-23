import QOU.Transcendental.MathlibExt.EdgeLoops.EqConj

/-!
# EdgeLoops: `pointOf_vert`

* `vertexPoint`: the point of the realization given by a vertex.
* `vert`: a vertex of a simplex.
* `pointOf_vert`

Archimedean step: T3 `pointOf_vert`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {K : SSet.{u}} {m n : ℕ} {Z : Type u} [TopologicalSpace Z]

variable (φ : C(toTop.obj K, Z))

/-- The point of the realization given by a vertex. -/
noncomputable abbrev vertexPoint (v : K _⦋0⦌) : toTop.obj K := pointOf v (vertices 0 0)

/-- A vertex of a simplex. -/
abbrev vert (x : K _⦋n⦌) (i : Fin (n + 1)) : K _⦋0⦌ := K.map (SimplexCategory.const ⦋0⦌ ⦋n⦌ i).op x

theorem pointOf_vert (x : K _⦋n⦌) (i : Fin (n + 1)) : vertexPoint (vert x i) = pointOf x (vertices n i) :=
  (pointOf_map _ x _).trans (congrArg _ (push_vertices _ 0))

end SSet
