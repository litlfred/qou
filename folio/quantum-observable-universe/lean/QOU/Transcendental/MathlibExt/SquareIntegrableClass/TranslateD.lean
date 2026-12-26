import QOU.Transcendental.MathlibExt.SquareIntegrableClass.HasFDerivAtTranslateInverse

/-!
# The class of a square-integrable form on the cone, and integration by parts, step 4 of 11: `translate_d`

The overview is in `QOU.Transcendental.MathlibExt.SquareIntegrableClass`.

Archimedean step: T3 `SquareIntegrableForms.translate_d`
-/

namespace MathlibExt.SquareIntegrableForms

open Set MeasureTheory SmoothForms ManifoldForms HermitianSquares SmoothVectors
    HomogeneousRepresentation
  LieCohomology
open scoped Topology ContDiff ENNReal InnerProductSpace

section Translates

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [StarRing A]
  [StarModule ℝ A] [ContinuousStar A] {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] {n : ℕ}

/-- The components of the exterior derivative. -/
theorem translate_d (η : smoothForms E (cone A) n) (v : Fin (n + 1) → Herm A) (g : Aˣ) :
    translate (d η).1 v (g : A) = (2⁻¹ : ℝ) • ∑ i : Fin (n + 1), (-1 : ℤ) ^ (i : ℕ) •
      fderiv ℝ (translate η.1 (i.removeNth v)) g ((g : A) * v i) := by
  have hg : sandwich (g : A) (star (g : A)) 1 ∈ cone A := (action A).mapsTo g one_mem_squares
  have h₁ : translate (d η).1 v (g : A) = translate (extDeriv η.1) v (g : A) :=
    congrArg (fun w : Herm A [⋀^Fin (n + 1)]→L[ℝ] E =>
      w fun j => sandwich (g : A) (star (g : A)) (v j)) (d_apply η hg)
  rw [h₁, translate_extDeriv ((η.2.1.contDiffAt ((cone A).isOpen.mem_nhds hg)).differentiableAt
    (by simp)), Finset.smul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [map_smul, smul_comm]

end Translates

end MathlibExt.SquareIntegrableForms
