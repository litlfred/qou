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

/-- Three transports on each side compose to one. -/
theorem eqToHom_comp_collect {C : Type*} [Category C] {a₁ a₂ a₃ a₄ b₁ b₂ b₃ b₄ : C} (e₁ : a₁ = a₂)
    (e₂ : a₂ = a₃) (e₃ : a₃ = a₄) (f : a₄ ⟶ b₄) (d₃ : b₄ = b₃) (d₂ : b₃ = b₂) (d₁ : b₂ = b₁) :
    eqToHom e₁ ≫ (eqToHom e₂ ≫ (eqToHom e₃ ≫ f ≫ eqToHom d₃) ≫ eqToHom d₂) ≫ eqToHom d₁ =
      eqToHom (e₁.trans (e₂.trans e₃)) ≫ f ≫ eqToHom (d₃.trans (d₂.trans d₁)) := by
  subst e₁ e₂ e₃ d₃ d₂ d₁
  simp

theorem edgeClass_map (θ : ⦋m⦌ ⟶ ⦋n⦌) (x : K _⦋n⦌) (i j : Fin (m + 1)) {v v' : K _⦋0⦌}
    (h : vert (K.map θ.op x) i = v) (h' : vert (K.map θ.op x) j = v') :
    edgeClass φ (K.map θ.op x) i j h h' =
      edgeClass φ x (θ.toOrderHom i) (θ.toOrderHom j) ((vert_map θ x i).symm.trans h)
        ((vert_map θ x j).symm.trans h') := by
  rw [edgeClass, mapClass_along_map, mapClass_congr (along φ x) (push_vertices θ i) (push_vertices θ j)]
  exact eqToHom_comp_collect _ _ _ _ _ _ _

end SSet
