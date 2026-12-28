import QOU.Transcendental.MathlibExt.EdgeLoops.VertexSectionEdge

/-!
# EdgeLoops: `simplexSection_map`

* `simplexSection`: the paths to the points of a simplex.
* `simplexSection_map`

Archimedean step: T3 `simplexSection_map`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {K : SSet.{u}} {m n : ℕ} {Z : Type u} [TopologicalSpace Z]

variable (φ : C(toTop.obj K, Z))

/-- The paths to the points of a simplex. -/
noncomputable def simplexSection {b : FundamentalGroupoid Z}
    (W₀ : ∀ v : K _⦋0⦌, b ⟶ ⟨φ (vertexPoint v)⟩) (x : K _⦋n⦌) (t : simplex.{u} n) :
    b ⟶ ⟨φ (pointOf x t)⟩ :=
  W₀ (vert x 0) ≫ eqToHom (fg_congr (congrArg φ (pointOf_vert x 0))) ≫
    mapClass (along φ x) (vertices n 0) t

/-- The transports between two composable morphisms, and after them, cancel. -/
theorem comp_eqToHom_collect_two {C : Type*} [Category C] {b p q r r₁ r₂ r₃ r₄ s s₁ s₂ : C}
    (w : b ⟶ p) (e₁ : p = q) (f : q ⟶ r) (e₂ : r = r₁) (e₃ : r₁ = r₂) (e₄ : r₂ = r₃) (e₅ : r₃ = r₄)
    (e₆ : r₄ = r) (g : r ⟶ s) (e₇ : s = s₁) (e₈ : s₁ = s₂) (e₉ : s₂ = s) :
    (((w ≫ eqToHom e₁ ≫ f ≫ eqToHom e₂) ≫ eqToHom e₃) ≫ eqToHom e₄ ≫ eqToHom e₅ ≫
      (eqToHom e₆ ≫ g ≫ eqToHom e₇) ≫ eqToHom e₈) ≫ eqToHom e₉ = w ≫ eqToHom e₁ ≫ f ≫ g := by
  subst e₁ e₂ e₃ e₄ e₅ e₇ e₈
  simp

theorem simplexSection_map {b : FundamentalGroupoid Z}
    (W₀ : ∀ v : K _⦋0⦌, b ⟶ ⟨φ (vertexPoint v)⟩)
    (edge : ∀ x : K _⦋1⦌, W₀ (vert x 0) ≫ edgeClass φ x 0 1 rfl rfl = W₀ (vert x 1))
    (θ : ⦋m⦌ ⟶ ⦋n⦌) (x : K _⦋n⦌) (t : simplex.{u} m) :
    simplexSection φ W₀ (K.map θ.op x) t ≫ eqToHom (fg_congr (congrArg φ (pointOf_map θ x t))) =
      simplexSection φ W₀ x (push θ t) := by
  rw [simplexSection, simplexSection,
    ← mapClass_comp (along φ x) (vertices n 0) (vertices n (θ.toOrderHom 0)) (push θ t),
    mapClass_along_map, mapClass_congr (along φ x) (push_vertices θ 0) rfl,
    ← vertexSection_congr φ W₀ (vert_map θ x 0).symm, ← vertexSection_edge φ W₀ edge x]
  exact comp_eqToHom_collect_two _ _ _ _ _ _ _ _ _ _ _ _

end SSet
