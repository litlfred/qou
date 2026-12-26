import QOU.Transcendental.MathlibExt.EdgeLoops.VertexSectionCongr

/-!
# EdgeLoops: `vertexSection_edge`

* `vertexSection_edge`: compatibility with the edges gives compatibility with the edges at the
  vertex `0` of all simplices.

Archimedean step: T3 `vertexSection_edge`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {K : SSet.{u}} {m n : ℕ} {Z : Type u} [TopologicalSpace Z]

variable (φ : C(toTop.obj K, Z))

/-- Compatibility with the edges gives compatibility with the edges at the vertex `0` of all
simplices. -/
theorem vertexSection_edge {b : FundamentalGroupoid Z} (W₀ : ∀ v : K _⦋0⦌, b ⟶ ⟨φ (vertexPoint v)⟩)
    (edge : ∀ x : K _⦋1⦌, W₀ (vert x 0) ≫ edgeClass φ x 0 1 rfl rfl = W₀ (vert x 1))
    (x : K _⦋n⦌) (j : Fin (n + 1)) :
    W₀ (vert x 0) ≫ edgeClass φ x 0 j rfl rfl = W₀ (vert x j) := by
  let θ : ⦋1⦌ ⟶ ⦋n⦌ := SimplexCategory.mkHom ⟨![0, j], by
    intro a b hab
    fin_cases a <;> fin_cases b
    · exact le_rfl
    · exact Fin.zero_le _
    · exact absurd hab (by decide)
    · exact le_rfl⟩
  have e := edge (K.map θ.op x)
  rw [edgeClass_map, ← vertexSection_congr φ W₀ (vert_map θ x 0).symm,
    ← vertexSection_congr φ W₀ (vert_map θ x 1).symm] at e
  have h₁ : vert x j = vert (K.map θ.op x) 1 := (vert_map θ x 1).symm
  rw [← cancel_mono (eqToHom (fg_congr (congrArg (fun v => φ (vertexPoint v)) h₁)))]
  refine Eq.trans ?_ e
  simp only [edgeClass, Category.assoc, eqToHom_trans, eqToHom_trans_assoc]
  rfl

end SSet
