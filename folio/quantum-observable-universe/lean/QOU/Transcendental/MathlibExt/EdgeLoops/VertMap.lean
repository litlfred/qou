import QOU.Transcendental.MathlibExt.EdgeLoops.PointOfVert

/-!
# EdgeLoops: `vert_map`

* `vert_map`

Archimedean step: T3 `vert_map`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {K : SSet.{u}} {m n : ℕ} {Z : Type u} [TopologicalSpace Z]

variable (φ : C(toTop.obj K, Z))

theorem vert_map (θ : ⦋m⦌ ⟶ ⦋n⦌) (x : K _⦋n⦌) (i : Fin (m + 1)) :
    vert (K.map θ.op x) i = vert x (θ.toOrderHom i) :=
  (FunctorToTypes.map_comp_apply K θ.op (SimplexCategory.const ⦋0⦌ ⦋m⦌ i).op x).symm

end SSet
