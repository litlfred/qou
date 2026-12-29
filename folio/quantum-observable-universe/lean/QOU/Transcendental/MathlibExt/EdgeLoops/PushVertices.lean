import QOU.Transcendental.MathlibExt.PathClass
import QOU.Transcendental.MathlibExt.RealizationPaths

/-!
# EdgeLoops: `push_vertices`

* `along`: the characteristic map of a simplex, followed by a map to a space.
* `push_vertices`

Archimedean step: T3 `push_vertices`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {K : SSet.{u}} {m n : ℕ} {Z : Type u} [TopologicalSpace Z]

instance (n : ℕ) : ContractibleSpace (simplex.{u} n) := contractibleSpace_simplex n

/-- The characteristic map of a simplex, followed by a map to a space. -/
noncomputable def along (φ : C(toTop.obj K, Z)) (x : K _⦋n⦌) : C(simplex.{u} n, Z) :=
  φ.comp (charMap x).hom

theorem push_vertices (θ : ⦋m⦌ ⟶ ⦋n⦌) (i : Fin (m + 1)) :
    push θ (vertices.{u} m i) = vertices n (θ.toOrderHom i) := by
  refine hom_ext_coord fun j => (push_apply θ _ j).trans ?_
  change ∑ l with θ.toOrderHom l = j, (Pi.single i 1 : Fin (m + 1) → ℝ) l =
    (Pi.single (θ.toOrderHom i) 1 : Fin (n + 1) → ℝ) j
  simp [Pi.single_apply, Finset.sum_filter, eq_comm]

end SSet
