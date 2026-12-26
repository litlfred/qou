import QOU.Transcendental.MathlibExt.SiegelComparison.WeightMulLe

/-!
# The comparison theorem for a group with Siegel sets, step 4 of 7: `continuous_siegelCoord`

The overview is in `QOU.Transcendental.MathlibExt.SiegelComparison`.

Archimedean step: T3 `GramCoordinates.continuous_siegelCoord`
-/

namespace MathlibExt.GramCoordinates

open Set Filter MeasureTheory SmoothForms HermitianSquares UnitModulus SquareIntegrableForms
  EquivariantDecomposition
open scoped ContDiff Topology ENNReal

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]
  [StarRing A] [StarModule ℝ A] [NormedStarGroup A] [NormOneClass A]

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {N : ℕ}
  {π : ∀ i, A →+* Op (𝕜 i) N} (hπ : ∀ i a, ‖π i a‖ ≤ ‖a‖) (hs : ∀ i a, π i (star a) = star (π i a))
include hπ hs

omit [FiniteDimensional ℝ A] [NormOneClass A] [Fintype ι] in
theorem continuous_siegelCoord (j : SiegelIndex ι N) :
    Continuous fun g : Aˣ => siegelCoord π j (pt g : Herm A) := by
  refine continuous_iff_continuousAt.2 fun a => ?_
  have h₁ : ContinuousAt (fun g : Aˣ => (pt (a⁻¹ * g) : Herm A)) a :=
    (continuous_pt.comp (continuous_const.mul continuous_id)).continuousAt
  have h₂ : (pt (a⁻¹ * a) : Herm A) = 1 := by
    rw [inv_mul_cancel]
    exact (action A).one_act 1 one_mem_squares
  have h₃ := (contDiffAt_siegelCoord hπ hs j a).continuousAt
  rw [← h₂] at h₃
  refine (h₃.comp (f := fun g : Aˣ => (pt (a⁻¹ * g) : Herm A)) h₁).congr (Eventually.of_forall ?_)
  intro g
  have h₄ := act_pt a (a⁻¹ * g)
  rw [mul_inv_cancel_left] at h₄
  exact congrArg (fun y : Herm A => siegelCoord π j (y : A)) h₄

end MathlibExt.GramCoordinates
