import QOU.Transcendental.MathlibExt.Subdivision.HomExtCoord

/-!
# Subdivision: `continuous_simplex_iff`

* `continuous_simplex_iff`: a map to the simplex is continuous when its coordinates are.

Archimedean step: T3 `continuous_simplex_iff`
-/

open CategoryTheory Opposite Simplicial MonoidalCategory

universe u

namespace TopCat

variable {n : ℕ}

theorem continuous_simplex_iff {T : Type*} [TopologicalSpace T] {f : T → simplex.{u} n} :
    Continuous f ↔ ∀ i, Continuous fun t => (f t).down.1 i := by
  refine ⟨fun h i => (Convexity.StdSimplex.continuous_weights_apply ℝ i).comp
    (continuous_uliftDown.comp h), fun h => continuous_uliftUp.comp ?_⟩
  exact (Convexity.StdSimplex.isEmbedding_toFun_comp_weights ℝ _).continuous_iff.mpr
    (continuous_pi h)

end TopCat
