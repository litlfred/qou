import QOU.Transcendental.MathlibExt.CocycleForm
import QOU.Transcendental.MathlibExt.HermitianGrowth
import QOU.Transcendental.MathlibExt.SquareIntegrableComparison

/-!
# Forms of controlled growth on the cone are square-integrable, step 1 of 7: `translate_pullUnit`

The overview is in `QOU.Transcendental.MathlibExt.SquareIntegrableGrowth`.

Archimedean step: T3 `SquareIntegrableForms.translate_pullUnit`
-/

namespace MathlibExt.SquareIntegrableForms

open Set MeasureTheory Filter SmoothForms HermitianSquares InvariantDerivative
  SmoothVectors ManifoldForms
open scoped Topology ContDiff ENNReal NNReal

section Bounds

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [StarRing A]
  [StarModule ℝ A] [ContinuousStar A] {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] {n : ℕ}

/-- The pullback of a form on the cone under `x ↦ g x g*`. -/
noncomputable abbrev pullUnit (g : Aˣ) : smoothForms E (cone A) n →ₗ[ℝ] smoothForms E (cone A) n :=
  pull (sandwich (g : A) (star (g : A)) : Herm A →L[ℝ] Herm A)
    (ContinuousLinearMap.contDiff _).contDiffOn ((action A).mapsTo g)

/-- The components of a pullback. -/
theorem translate_pullUnit (η : smoothForms E (cone A) n) (v : Fin n → Herm A) (g c : Aˣ) :
    translate (pullUnit g η).1 v (c : A) = translate η.1 v (g * c) := by
  rw [translate_mul]
  refine (congrArg (fun w : Herm A [⋀^Fin n]→L[ℝ] E => w fun j => sandwich (c : A) (star (c : A))
      (v j))
    (pull_apply _ _ η ((action A).mapsTo c one_mem_squares))).trans ?_
  rw [ContinuousLinearMap.fderiv]
  rfl

end Bounds

end MathlibExt.SquareIntegrableForms
