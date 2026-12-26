import QOU.Transcendental.MathlibExt.SiegelCutoff.BumpSumNonneg

/-!
# A cutoff function of controlled growth from reduction theory, step 5 of 9: `exists_isSiegel_of_bumpSum_ne_zero`

The overview is in `QOU.Transcendental.MathlibExt.SiegelCutoff`.

Archimedean step: T3 `GramCoordinates.exists_isSiegel_of_bumpSum_ne_zero`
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
theorem exists_isSiegel_of_bumpSum_ne_zero {x : Herm A} (h : bumpSum (π := π) F β x ≠ 0) :
    ∃ t ∈ F, IsSiegel π β.rOut ((action A).act t⁻¹ x : Herm A) := by
  obtain ⟨t, ht, h⟩ := Finset.exists_ne_zero_of_sum_ne_zero h
  exact ⟨t, ht, isSiegel_of_siegelBump_ne_zero h⟩

end MathlibExt.GramCoordinates
