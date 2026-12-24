import QOU.Transcendental.MathlibExt.SiegelCutoff.ExistsIsSiegelOfBumpSumNeZero

/-!
# A cutoff function of controlled growth from reduction theory, step 6 of 9: `one_le_bumpSum`

The overview is in `QOU.Transcendental.MathlibExt.SiegelCutoff`.

Archimedean step: T3 `GramCoordinates.one_le_bumpSum`
-/

namespace MathlibExt.GramCoordinates

open Set SmoothForms HermitianSquares
open scoped ContDiff Topology

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {N : ℕ} {A : Type}
  [NormedRing A] [NormOneClass A] [NormedAlgebra ℝ A] [CompleteSpace A] [StarRing A]
  [StarModule ℝ A] [ContinuousStar A] {π : ∀ i, A →+* Op (𝕜 i) N}
  (hπ : ∀ i a, ‖π i a‖ ≤ ‖a‖) (hs : ∀ i a, π i (star a) = star (π i a))
  {Γ : Type} [Group Γ] (f : Γ →* Aˣ) (F : Finset Aˣ) (β : ContDiffBump (0 : ℝ))

variable {F β}

omit [NormOneClass A] in
theorem one_le_bumpSum {x : Herm A} {t : Aˣ} (ht : t ∈ F)
    (h : IsSiegel π β.rIn ((action A).act t⁻¹ x : Herm A)) : 1 ≤ bumpSum (π := π) F β x := by
  rw [← siegelBump_eq_one h]
  exact Finset.single_le_sum
    (f := fun t => siegelBump π β ((action A).act t⁻¹ x : Herm A))
    (fun _ _ => siegelBump_nonneg β _) ht

end MathlibExt.GramCoordinates
