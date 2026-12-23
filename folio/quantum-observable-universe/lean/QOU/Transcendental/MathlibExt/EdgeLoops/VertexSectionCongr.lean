import QOU.Transcendental.MathlibExt.EdgeLoops.EdgeClassMap

/-!
# EdgeLoops: `vertexSection_congr`

* `vertexSection_congr`

Archimedean step: T3 `vertexSection_congr`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {K : SSet.{u}} {m n : ℕ} {Z : Type u} [TopologicalSpace Z]

variable (φ : C(toTop.obj K, Z))

theorem vertexSection_congr {b : FundamentalGroupoid Z} (W₀ : ∀ v : K _⦋0⦌, b ⟶ ⟨φ (vertexPoint v)⟩)
    {v v' : K _⦋0⦌} (h : v = v') :
    W₀ v ≫ eqToHom (fg_congr (congrArg (fun v => φ (vertexPoint v)) h)) = W₀ v' := by
  subst h; simp

end SSet
