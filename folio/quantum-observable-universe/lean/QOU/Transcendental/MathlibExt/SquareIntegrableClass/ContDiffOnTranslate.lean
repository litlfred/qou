import MathlibExt.AlternatingPairing
import MathlibExt.InverseCosetFunction
import QOU.Transcendental.MathlibExt.CasimirDecomposition
import QOU.Transcendental.MathlibExt.HermitianTranslates
import QOU.Transcendental.MathlibExt.SmoothRepresentatives

/-!
# The class of a square-integrable form on the cone, and integration by parts, step 1 of 11: `contDiffOn_translate`

The overview is in `QOU.Transcendental.MathlibExt.SquareIntegrableClass`.

Archimedean step: T3 `SquareIntegrableForms.contDiffOn_translate`
-/

namespace MathlibExt.SquareIntegrableForms

open Set MeasureTheory SmoothForms ManifoldForms HermitianSquares SmoothVectors
    HomogeneousRepresentation
  LieCohomology
open scoped Topology ContDiff ENNReal InnerProductSpace

section Translates

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [StarRing A]
  [StarModule ℝ A] [ContinuousStar A] {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] {n : ℕ}

/-- The components of a smooth form are smooth. -/
theorem contDiffOn_translate (η : smoothForms E (cone A) n) (v : Fin n → Herm A) :
    ContDiffOn ℝ ∞ (translate η.1 v) {x : A | IsUnit x} := by
  have h₀ : ContDiffOn ℝ ∞ (fun x : A => sandwich x (star x)) {x : A | IsUnit x} :=
    contDiffOn_sandwich contDiffOn_id ((starL' ℝ : A ≃L[ℝ] A).contDiff.contDiffOn)
  have h₁ : ContDiffOn ℝ ∞ (fun x : A => η.1 (sandwich x (star x) 1)) {x : A | IsUnit x} :=
    η.2.1.comp (h₀.clm_apply contDiffOn_const) fun x ⟨g, hg⟩ => by
      rw [← hg]
      exact (action A).mapsTo g one_mem_squares
  exact ((ContinuousMultilinearMap.apply ℝ (fun _ : Fin n => Herm A) E v).comp
    (ContinuousAlternatingMap.toContinuousMultilinearMapCLM ℝ)).contDiff.comp_contDiffOn
    (contDiffOn_compContinuousLinearMap h₁ h₀)

end Translates

end MathlibExt.SquareIntegrableForms
