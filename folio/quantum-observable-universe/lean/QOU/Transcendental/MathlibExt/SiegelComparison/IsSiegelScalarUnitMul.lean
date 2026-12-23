import QOU.Transcendental.MathlibExt.SiegelComparison.IsClosedIsSiegel

/-!
# The comparison theorem for a group with Siegel sets, step 6 of 7: `isSiegel_scalarUnit_mul`

The overview is in `QOU.Transcendental.MathlibExt.SiegelComparison`.

Archimedean step: T3 `GramCoordinates.isSiegel_scalarUnit_mul`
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

omit hs [FiniteDimensional ℝ A] [NormOneClass A] [Fintype ι] in
theorem isSiegel_scalarUnit_mul {c r : ℝ} (hr : 0 < r) {g : Aˣ}
    (h : IsSiegel π c (pt g : Herm A)) : IsSiegel π c (pt (scalarUnit r hr * g) : Herm A) := by
  intro j
  have h₁ : IsUnit ((pt g : Herm A) : A) := by
    rw [coe_pt]
    exact g.isUnit.mul g.isUnit.star
  rw [pt_scalarUnit_mul]
  change |siegelCoord π j (r • ((pt g : Herm A) : A))| ≤ c
  rw [siegelCoord_smul hπ hr.ne' h₁]
  exact h j

end MathlibExt.GramCoordinates
