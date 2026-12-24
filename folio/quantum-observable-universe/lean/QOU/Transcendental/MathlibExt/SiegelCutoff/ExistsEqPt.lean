import QOU.Transcendental.MathlibExt.SiegelCutoff.ActPt

/-!
# A cutoff function of controlled growth from reduction theory, step 3 of 9: `exists_eq_pt`

The overview is in `QOU.Transcendental.MathlibExt.SiegelCutoff`.

Archimedean step: T3 `GramCoordinates.exists_eq_pt`
-/

namespace MathlibExt.GramCoordinates

open Set SmoothForms HermitianSquares
open scoped ContDiff Topology

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {N : ℕ} {A : Type}
  [NormedRing A] [NormOneClass A] [NormedAlgebra ℝ A] [CompleteSpace A] [StarRing A]
  [StarModule ℝ A] [ContinuousStar A] {π : ∀ i, A →+* Op (𝕜 i) N}
  (hπ : ∀ i a, ‖π i a‖ ≤ ‖a‖) (hs : ∀ i a, π i (star a) = star (π i a))
  {Γ : Type} [Group Γ] (f : Γ →* Aˣ) (F : Finset Aˣ) (β : ContDiffBump (0 : ℝ))

omit [NormOneClass A] in
theorem exists_eq_pt {x : Herm A} (hx : x ∈ cone A) : ∃ g : Aˣ, x = pt g := by
  obtain ⟨g, hg⟩ := hx
  exact ⟨g, Subtype.ext (hg.trans (coe_pt g).symm)⟩

end MathlibExt.GramCoordinates
