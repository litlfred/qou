import QOU.Transcendental.MathlibExt.EdgeLoops.SimplexSectionMap

/-!
# EdgeLoops: `simplexSection_vertex`

* `simplexSection_vertex`

Archimedean step: T3 `simplexSection_vertex`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {K : SSet.{u}} {m n : ℕ} {Z : Type u} [TopologicalSpace Z]

variable (φ : C(toTop.obj K, Z))

theorem simplexSection_vertex {b : FundamentalGroupoid Z}
    (W₀ : ∀ v : K _⦋0⦌, b ⟶ ⟨φ (vertexPoint v)⟩) (v : K _⦋0⦌) :
    simplexSection φ W₀ v (vertices 0 0) = W₀ v := by
  have h : vert v 0 = v := by
    have : SimplexCategory.const ⦋0⦌ ⦋0⦌ 0 = 𝟙 _ := Subsingleton.elim _ _
    rw [vert, this]
    exact congrArg (fun f : K _⦋0⦌ ⟶ K _⦋0⦌ => f v) (K.map_id _)
  rw [simplexSection, mapClass_self, ← vertexSection_congr φ W₀ h]
  exact congrArg _ (Category.comp_id _)

end SSet
