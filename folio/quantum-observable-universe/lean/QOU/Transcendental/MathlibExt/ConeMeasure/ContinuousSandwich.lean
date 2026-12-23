import QOU.Transcendental.MathlibExt.ConeMeasure.SquareMul

/-!
# Integrals over the cone of Hermitian squares and integrals over the group of units, step 2 of 11: `continuous_sandwich`

The overview is in `QOU.Transcendental.MathlibExt.ConeMeasure`.

Archimedean step: T3 `HermitianSquares.continuous_sandwich`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms MeasureTheory Filter
open scoped Topology ContDiff ENNReal NNReal Pointwise

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A]

omit [CompleteSpace A] in
theorem continuous_sandwich : Continuous fun p : Aˣ × Herm A =>
    sandwich (p.1 : A) (star (p.1 : A)) p.2 := by
  have h : Continuous fun p : Aˣ × Herm A => (p.1 : A) * (p.2 : A) * star (p.1 : A) := by
    have h₁ : Continuous fun p : Aˣ × Herm A => (p.1 : A) := Units.continuous_val.comp continuous_fst
    exact (h₁.mul (continuous_subtype_val.comp continuous_snd)).mul h₁.star
  exact continuous_induced_rng.2 (h.congr fun p => (coe_sandwich _ _).symm)

end MathlibExt.HermitianSquares
