import QOU.Transcendental.MathlibExt.SiegelBump.SiegelBumpSmul

/-!
# A bump function on a Siegel set, step 8 of 12: `one_le_norm_mul_norm_inv`

The overview is in `QOU.Transcendental.MathlibExt.SiegelBump`.

Archimedean step: T3 `GramCoordinates.one_le_norm_mul_norm_inv`
-/

namespace MathlibExt.GramCoordinates

open StarDot SmoothForms HermitianSquares
open scoped InnerProductSpace ContDiff Topology

variable {ι : Type} {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {N : ℕ}

section Growth

variable {A : Type} [NormedRing A] [NormOneClass A] [NormedAlgebra ℝ A] [CompleteSpace A]
  [StarRing A] [StarModule ℝ A] [ContinuousStar A] {π : ∀ i, A →+* Op (𝕜 i) N}
  (hπ : ∀ i a, ‖π i a‖ ≤ ‖a‖) (hs : ∀ i a, π i (star a) = star (π i a))

omit [NormedAlgebra ℝ A] [CompleteSpace A] [StarRing A] [StarModule ℝ A] [ContinuousStar A] in
theorem one_le_norm_mul_norm_inv (a : Aˣ) : 1 ≤ ‖(a : A)‖ * ‖(↑a⁻¹ : A)‖ := by
  have h := norm_mul_le (a : A) ↑a⁻¹
  rwa [a.mul_inv, norm_one] at h

end Growth

end MathlibExt.GramCoordinates
