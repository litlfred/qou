import QOU.Transcendental.MathlibExt.SquareIntegrableClass.ContDiffOnTranslate

/-!
# The class of a square-integrable form on the cone, and integration by parts, step 2 of 11: `differentiableAt_translate`

The overview is in `QOU.Transcendental.MathlibExt.SquareIntegrableClass`.

Archimedean step: T3 `SquareIntegrableForms.differentiableAt_translate`
-/

namespace MathlibExt.SquareIntegrableForms

open Set MeasureTheory SmoothForms ManifoldForms HermitianSquares SmoothVectors
    HomogeneousRepresentation
  LieCohomology
open scoped Topology ContDiff ENNReal InnerProductSpace

section Translates

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [StarRing A]
  [StarModule ℝ A] [ContinuousStar A] {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] {n : ℕ}

theorem differentiableAt_translate (η : smoothForms E (cone A) n) (v : Fin n → Herm A) (g : Aˣ) :
    DifferentiableAt ℝ (translate η.1 v) (g : A) :=
  ((contDiffOn_translate η v).contDiffAt ((isOpen_isUnit A).mem_nhds g.isUnit)).differentiableAt
    (by simp)

end Translates

end MathlibExt.SquareIntegrableForms
