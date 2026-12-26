import QOU.Transcendental.MathlibExt.SiegelCutoff.ExistsEqPt

/-!
# A cutoff function of controlled growth from reduction theory, step 4 of 9: `bumpSum_nonneg`

The overview is in `QOU.Transcendental.MathlibExt.SiegelCutoff`.

Archimedean step: T3 `GramCoordinates.bumpSum_nonneg`
-/

namespace MathlibExt.GramCoordinates

open Set SmoothForms HermitianSquares
open scoped ContDiff Topology

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {N : ℕ} {A : Type}
  [NormedRing A] [NormOneClass A] [NormedAlgebra ℝ A] [CompleteSpace A] [StarRing A]
  [StarModule ℝ A] [ContinuousStar A] {π : ∀ i, A →+* Op (𝕜 i) N}
  (hπ : ∀ i a, ‖π i a‖ ≤ ‖a‖) (hs : ∀ i a, π i (star a) = star (π i a))
  {Γ : Type} [Group Γ] (f : Γ →* Aˣ) (F : Finset Aˣ) (β : ContDiffBump (0 : ℝ))

/-- The sum of the translates of the bump function by a finite set. -/
noncomputable def bumpSum (x : Herm A) : ℝ :=
  ∑ t ∈ F, siegelBump π β ((action A).act t⁻¹ x : Herm A)

variable {F β}

omit [NormOneClass A] in
theorem bumpSum_nonneg (x : Herm A) : 0 ≤ bumpSum (π := π) F β x :=
  Finset.sum_nonneg fun _ _ => siegelBump_nonneg β _

end MathlibExt.GramCoordinates
