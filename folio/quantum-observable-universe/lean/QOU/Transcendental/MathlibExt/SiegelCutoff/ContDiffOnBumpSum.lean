import QOU.Transcendental.MathlibExt.SiegelCutoff.OneLeBumpSum

/-!
# A cutoff function of controlled growth from reduction theory, step 7 of 9: `contDiffOn_bumpSum`

The overview is in `QOU.Transcendental.MathlibExt.SiegelCutoff`.

Archimedean step: T3 `GramCoordinates.contDiffOn_bumpSum`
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

include hπ hs

omit [NormOneClass A] in
theorem contDiffOn_bumpSum : ContDiffOn ℝ ∞ (bumpSum (π := π) F β) (cone A) :=
  ContDiffOn.sum fun t _ => (contDiffOn_siegelBump hπ hs β).comp ((action A).contDiffOn t⁻¹)
    ((action A).mapsTo t⁻¹)

end MathlibExt.GramCoordinates
