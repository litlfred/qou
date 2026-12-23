import Mathlib.Analysis.Calculus.FDeriv.Mul
import QOU.Transcendental.MathlibExt.HermitianSquares
import QOU.Transcendental.MathlibExt.InvariantDerivative

/-!
# Forms on the cone of Hermitian squares as functions on the group of units, step 1 of 7: `translate_mul`

The overview is in `QOU.Transcendental.MathlibExt.HermitianTranslates`.

Archimedean step: T3 `HermitianSquares.translate_mul`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms InvariantDerivative
open scoped Topology ContDiff

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] {n : ℕ}

/-- The value at `1` of the translate of a form by an element of the algebra. -/
noncomputable def translate (η : Herm A → Herm A [⋀^Fin n]→L[ℝ] F) (v : Fin n → Herm A) (g : A) :
    F :=
  η (sandwich g (star g) 1) fun j => sandwich g (star g) (v j)

theorem translate_mul (η : Herm A → Herm A [⋀^Fin n]→L[ℝ] F) (v : Fin n → Herm A) (g h : A) :
    translate η v (g * h) = η (sandwich g (star g) (sandwich h (star h) 1))
      fun j => sandwich g (star g) (sandwich h (star h) (v j)) := by
  simp only [translate, sandwich_mul]

end MathlibExt.HermitianSquares
