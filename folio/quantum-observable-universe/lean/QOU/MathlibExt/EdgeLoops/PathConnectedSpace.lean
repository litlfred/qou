import QOU.Transcendental.MathlibExt.EdgeLoops.PointOfVertices

/-!
# EdgeLoops: `pathConnectedSpace`

* `pathConnectedSpace`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {K : SSet.{u}} {m n : ℕ} {Z : Type u} [TopologicalSpace Z]

theorem pathConnectedSpace (h₀ : Subsingleton (K _⦋0⦌)) (x₀ : K _⦋0⦌) :
    PathConnectedSpace (toTop.obj K) := by
  have j (p : toTop.obj K) : Joined (pointOf x₀ (vertices 0 0)) p := by
    obtain ⟨n, x, t, rfl⟩ := exists_pointOf p
    rw [← pointOf_vertices h₀ x₀ x 0]
    exact ⟨(PathConnectedSpace.somePath (vertices n 0) t).map (charMap x).hom.continuous⟩
  exact ⟨⟨pointOf x₀ (vertices 0 0)⟩, fun p q => (j p).symm.trans (j q)⟩

end SSet
