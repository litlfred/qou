import QOU.Transcendental.MathlibExt.EdgeLoops.ExistsExtension

/-!
# Loops in the realization are products of edges

`SSet.exists_extension`: a choice of paths to the vertices of a realization that is compatible with
the edges extends to all points, compatibly with all paths.

`SSet.exists_section`: let `K` be a simplicial set with one vertex and `φ` a continuous map from
`|K|` to a space. If `φ` sends the edges of `K` to null-homotopic loops, it sends all loops to
null-homotopic loops.

Archimedean step: T3 `exists_section`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {K : SSet.{u}} {m n : ℕ} {Z : Type u} [TopologicalSpace Z]

variable (φ : C(toTop.obj K, Z))

/-- If the edges are sent to null-homotopic loops, there is a compatible choice of paths from the base
point. -/
theorem exists_section (h₀ : Subsingleton (K _⦋0⦌)) (x₀ : K _⦋0⦌)
    (edge : ∀ x : K _⦋1⦌, ∃ h, mapClass (along φ x) (vertices 1 0) (vertices 1 1) = eqToHom h) :
    ∃ w : ∀ p : toTop.obj K, (⟨φ (vertexPoint x₀)⟩ : FundamentalGroupoid Z) ⟶ ⟨φ p⟩,
      ∀ (p q : toTop.obj K) (γ : Path p q), w p ≫ pathClass (γ.map φ.continuous) = w q := by
  obtain ⟨w, -, hw⟩ := exists_extension φ
    (fun v => eqToHom (fg_congr (congrArg (fun v => φ (vertexPoint v)) (h₀.elim x₀ v)))) fun x => by
      obtain ⟨h, e⟩ := edge x
      rw [edgeClass, e]
      exact (congrArg (eqToHom _ ≫ ·) ((congrArg (eqToHom _ ≫ ·) (eqToHom_trans _ _)).trans
        (eqToHom_trans _ _))).trans (eqToHom_trans _ _)
  exact ⟨w, hw⟩

end SSet
