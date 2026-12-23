import QOU.Transcendental.MathlibExt.HermitianTranslates
import QOU.Transcendental.MathlibExt.InfinitesimalEquivariance
import QOU.Transcendental.MathlibExt.PullbackSmooth

/-!
# Smooth forms on the cone of Hermitian squares from equivariant functions on the group of units, step 1 of 5: `sandwich_inv_sandwich`

The overview is in `QOU.Transcendental.MathlibExt.FormsFromFunctions`.

Archimedean step: T3 `HermitianSquares.sandwich_inv_sandwich`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms ManifoldForms
open scoped Topology ContDiff

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] {n : ℕ}

theorem sandwich_inv_sandwich (g : Aˣ) (x : Herm A) :
    sandwich (↑g⁻¹ : A) (star (↑g⁻¹ : A)) (sandwich (g : A) (star (g : A)) x) = x := by
  refine Eq.trans ?_ (sandwich_one_one x)
  rw [← sandwich_mul, g.inv_mul]

end MathlibExt.HermitianSquares
