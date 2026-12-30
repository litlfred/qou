import QOU.Transcendental.MathlibExt.EdgeLoops.SimplexSectionVertex

/-!
# EdgeLoops: `exists_extension`

* `exists_extension`: a choice of paths to the vertices that is compatible with the edges extends
  to a choice of paths to all points that is compatible with all paths.

Archimedean step: T3 `exists_extension`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {K : SSet.{u}} {m n : ℕ} {Z : Type u} [TopologicalSpace Z]

variable (φ : C(toTop.obj K, Z))

/-- A choice of paths to the vertices that is compatible with the edges extends to a choice of paths to
all points that is compatible with all paths. -/
theorem exists_extension {b : FundamentalGroupoid Z} (W₀ : ∀ v : K _⦋0⦌, b ⟶ ⟨φ (vertexPoint v)⟩)
    (edge : ∀ x : K _⦋1⦌, W₀ (vert x 0) ≫ edgeClass φ x 0 1 rfl rfl = W₀ (vert x 1)) :
    ∃ w : ∀ p : toTop.obj K, b ⟶ ⟨φ p⟩, (∀ v, w (vertexPoint v) = W₀ v) ∧
      ∀ (p q : toTop.obj K) (γ : Path p q), w p ≫ pathClass (γ.map φ.continuous) = w q := by
  let S := Σ z : Z, (b ⟶ (⟨z⟩ : FundamentalGroupoid Z))
  have ext {z z' : Z} (g : b ⟶ ⟨z⟩) (g' : b ⟶ ⟨z'⟩) (h : z = z')
      (e : g ≫ eqToHom (fg_congr h) = g') : (⟨z, g⟩ : S) = ⟨z', g'⟩ := by
    subst h; simp at e; rw [e]
  let G : toTop.obj K → S := descFun (fun n x t => ⟨φ (pointOf x t), simplexSection φ W₀ x t⟩) (by
    intro m n θ x t
    exact ext _ _ (congrArg φ (pointOf_map θ x t)) (simplexSection_map φ W₀ edge θ x t))
  have hG (n) (x : K _⦋n⦌) (t) : G (pointOf x t) = ⟨φ (pointOf x t), simplexSection φ W₀ x t⟩ :=
    descFun_pointOf _ _ x t
  have hp (p) : (G p).1 = φ p := by
    obtain ⟨n, x, t, rfl⟩ := exists_pointOf p
    rw [hG]
  let w (p) : b ⟶ ⟨φ p⟩ := (G p).2 ≫ eqToHom (fg_congr (hp p))
  have hw (n) (x : K _⦋n⦌) (t) : w (pointOf x t) = simplexSection φ W₀ x t := by
    have h : ∀ (s : S) (e : s = ⟨φ (pointOf x t), simplexSection φ W₀ x t⟩) (h : s.1 = φ (pointOf x t)),
        s.2 ≫ eqToHom (fg_congr h) = simplexSection φ W₀ x t := by
      rintro _ rfl h; simp
    exact h _ (hG n x t) (hp _)
  refine ⟨w, fun v => ?_, fun p q γ => path_induction K
    (fun x y γ => w x ≫ pathClass (γ.map φ.continuous) = w y) ⟨?_, ?_⟩ ?_ p q γ⟩
  · rw [hw]
    exact simplexSection_vertex φ W₀ v
  · intro x y γ γ' h e
    rw [← e, pathClass_eq_iff.mpr (h.symm.map φ)]
  · intro x y z γ γ' e e'
    rw [Path.map_trans, pathClass_trans, ← Category.assoc, e, e']
  · intro n x a b δ
    change w (pointOf x a) ≫ _ = w (pointOf x b)
    rw [hw, hw]
    have := mapClass_eq (along φ x) δ
    change _ ≫ pathClass (δ.map (along φ x).continuous) = _
    rw [this, simplexSection, simplexSection]
    exact (Category.assoc _ _ _).trans <| congrArg (W₀ (vert x 0) ≫ ·) <|
      (Category.assoc _ _ _).trans <| congrArg (eqToHom _ ≫ ·) (mapClass_comp (along φ x) _ a b)

end SSet
