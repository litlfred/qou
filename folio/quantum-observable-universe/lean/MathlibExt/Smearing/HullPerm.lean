/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.StraightDegree.Geometry

/-!
# The open simplex on independent vectors, and permutations of vertices

Let `Y` be a geometry in the affine hyperplane `φ = 1` of a real vector space `V`. For independent vectors `e₀, …, e_d`, which may be
ideal points, `Geom.inside e` is the set of points of `Y` whose barycentric coordinates with respect to `e` are positive.
The hull of points of `Y` does not depend on their order (`Geom.hull_perm`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set MathlibExt.OrderedConeCocycle

variable {d : ℕ} {V Y : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [TopologicalSpace Y]
  (g : Geom d V Y)

/-- The open simplex on vectors that need not come from points. -/
def Geom.inside (e : Fin (d + 1) → V) : Set Y :=
  {y | ∀ i, 0 < g.ω e * coord g.ω e (g.L y) i}

/-- The hull does not depend on the order of the points. -/
theorem Geom.hull_perm (σ : Equiv.Perm (Fin (d + 1))) (w : Fin (d + 1) → Y) :
    g.hull (w ∘ σ) = g.hull w := by
  have key : ∀ (σ : Equiv.Perm (Fin (d + 1))) (w : Fin (d + 1) → Y), g.hull w ⊆ g.hull (w ∘ σ) := by
    rintro σ w y ⟨r, hr, c, hc, h⟩
    exact ⟨r, hr, c ∘ σ, fun i => hc _, h.trans
      (Equiv.sum_comp σ fun i => c i • (g.L ∘ w) i).symm⟩
  refine Subset.antisymm ?_ (key σ w)
  have := key σ⁻¹ (w ∘ σ)
  rwa [Function.comp_assoc, show (σ ∘ (σ⁻¹ : Equiv.Perm (Fin (d + 1)))) = id from
    funext fun i => σ.apply_symm_apply i, Function.comp_id] at this

end MathlibExt.StraightDegree
