import QOU.Transcendental.MathlibExt.ConeCohomology
import QOU.Transcendental.MathlibExt.SiegelBump

/-!
# A cutoff function of controlled growth from reduction theory, step 1 of 9: `coe_pt`

The overview is in `QOU.Transcendental.MathlibExt.SiegelCutoff`.

Archimedean step: T3 `GramCoordinates.coe_pt`
-/

namespace MathlibExt.GramCoordinates

open Set SmoothForms HermitianSquares
open scoped ContDiff Topology

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {N : ℕ} {A : Type}
  [NormedRing A] [NormOneClass A] [NormedAlgebra ℝ A] [CompleteSpace A] [StarRing A]
  [StarModule ℝ A] [ContinuousStar A] {π : ∀ i, A →+* Op (𝕜 i) N}
  (hπ : ∀ i a, ‖π i a‖ ≤ ‖a‖) (hs : ∀ i a, π i (star a) = star (π i a))
  {Γ : Type} [Group Γ] (f : Γ →* Aˣ) (F : Finset Aˣ) (β : ContDiffBump (0 : ℝ))

/-- The point `g g*` of the cone. -/
noncomputable def pt (g : Aˣ) : Herm A := (action A).act g 1

omit [NormOneClass A] [CompleteSpace A] in
theorem coe_pt [CompleteSpace A] (g : Aˣ) : (pt g : A) = g * star (g : A) := sandwich_one (g : A)

end MathlibExt.GramCoordinates
