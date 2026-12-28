import QOU.Transcendental.MathlibExt.EdgeLoops.EdgeClassComp

/-!
# EdgeLoops: `edgeClass_map`

* `edgeClass_map`

Archimedean step: T3 `edgeClass_map`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {K : SSet.{u}} {m n : ℕ} {Z : Type u} [TopologicalSpace Z]

variable (φ : C(toTop.obj K, Z))

theorem edgeClass_map (θ : ⦋m⦌ ⟶ ⦋n⦌) (x : K _⦋n⦌) (i j : Fin (m + 1)) {v v' : K _⦋0⦌}
    (h : vert (K.map θ.op x) i = v) (h' : vert (K.map θ.op x) j = v') :
    edgeClass φ (K.map θ.op x) i j h h' =
      edgeClass φ x (θ.toOrderHom i) (θ.toOrderHom j) ((vert_map θ x i).symm.trans h)
        ((vert_map θ x j).symm.trans h') := by
  rw [edgeClass, mapClass_along_map, mapClass_congr (along φ x) (push_vertices θ i) (push_vertices θ j)]
  exact eqToHom_comp_collect _ _ _ _ _ _ _

end SSet
