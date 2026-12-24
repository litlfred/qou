import QOU.Transcendental.MathlibExt.EdgeLoops.PushVertices

/-!
# EdgeLoops: `pointOf_vertices`

* `pointOf_vertices`

Archimedean step: T3 `pointOf_vertices`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {K : SSet.{u}} {m n : ℕ} {Z : Type u} [TopologicalSpace Z]

theorem pointOf_vertices (h₀ : Subsingleton (K _⦋0⦌)) (x₀ : K _⦋0⦌) (x : K _⦋n⦌) (i : Fin (n + 1)) :
    pointOf x (vertices n i) = pointOf x₀ (vertices 0 0) := by
  let θ : ⦋0⦌ ⟶ ⦋n⦌ := SimplexCategory.const _ _ i
  rw [h₀.elim x₀ (K.map θ.op x), pointOf_map]
  exact congrArg _ (push_vertices θ 0).symm

end SSet
