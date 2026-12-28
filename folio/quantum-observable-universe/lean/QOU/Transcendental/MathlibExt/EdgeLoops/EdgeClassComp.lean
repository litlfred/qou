import QOU.Transcendental.MathlibExt.EdgeLoops.VertMap

/-!
# EdgeLoops: `edgeClass_comp`

* `edgeClass`: the class of the image of the edge from the vertex `i` to the vertex `j` of a
  simplex.
* `edgeClass_comp`

Archimedean step: T3 `edgeClass_comp`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {K : SSet.{u}} {m n : ℕ} {Z : Type u} [TopologicalSpace Z]

variable (φ : C(toTop.obj K, Z))

/-- The class of the image of the edge from the vertex `i` to the vertex `j` of a simplex. -/
noncomputable def edgeClass (x : K _⦋n⦌) (i j : Fin (n + 1)) {v v' : K _⦋0⦌} (h : vert x i = v)
    (h' : vert x j = v') :
    (⟨φ (vertexPoint v)⟩ : FundamentalGroupoid Z) ⟶ ⟨φ (vertexPoint v')⟩ :=
  eqToHom (fg_congr (congrArg φ (by rw [← h, pointOf_vert]; rfl))) ≫
    mapClass (along φ x) (vertices n i) (vertices n j) ≫
    eqToHom (fg_congr (congrArg φ (by rw [← h', pointOf_vert]; rfl)))

/-- Composition across two transports that cancel. -/
theorem eqToHom_comp_cancel {C : Type*} [Category C] {a a' b b' c c' : C} (e₁ : a = a')
    (f : a' ⟶ b) (e₂ : b = b') (g : b ⟶ c) (e₃ : c = c') :
    (eqToHom e₁ ≫ f ≫ eqToHom e₂) ≫ eqToHom e₂.symm ≫ g ≫ eqToHom e₃ =
      eqToHom e₁ ≫ (f ≫ g) ≫ eqToHom e₃ := by
  subst e₁ e₂ e₃
  simp

theorem edgeClass_comp (x : K _⦋n⦌) (i j l : Fin (n + 1)) {v v' v'' : K _⦋0⦌} (h : vert x i = v)
    (h' : vert x j = v') (h'' : vert x l = v'') :
    edgeClass φ x i j h h' ≫ edgeClass φ x j l h' h'' = edgeClass φ x i l h h'' := by
  rw [edgeClass, edgeClass, edgeClass,
    ← mapClass_comp (along φ x) (vertices n i) (vertices n j) (vertices n l)]
  exact eqToHom_comp_cancel _ _ _ _ _

end SSet
