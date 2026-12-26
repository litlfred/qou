import QOU.Transcendental.MathlibExt.SiegelBump.ExistsNormIteratedFDerivSiegelCoordLe

/-!
# A bump function on a Siegel set, step 11 of 12: `exists_norm_iteratedFDeriv_siegelBump_le`

The overview is in `QOU.Transcendental.MathlibExt.SiegelBump`.

Archimedean step: T3 `GramCoordinates.exists_norm_iteratedFDeriv_siegelBump_le`
-/

namespace MathlibExt.GramCoordinates

open StarDot SmoothForms HermitianSquares
open scoped InnerProductSpace ContDiff Topology

variable {ι : Type} {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {N : ℕ}

section Growth

variable {A : Type} [NormedRing A] [NormOneClass A] [NormedAlgebra ℝ A] [CompleteSpace A]
  [StarRing A] [StarModule ℝ A] [ContinuousStar A] {π : ∀ i, A →+* Op (𝕜 i) N}
  (hπ : ∀ i a, ‖π i a‖ ≤ ‖a‖) (hs : ∀ i a, π i (star a) = star (π i a))

include hπ hs

variable [Fintype ι]

/-- **The growth of the derivatives of the bump function on a Siegel set.** -/
theorem exists_norm_iteratedFDeriv_siegelBump_le (β : ContDiffBump (0 : ℝ)) (n : ℕ) :
    ∃ C, 0 ≤ C ∧ ∀ a : Aˣ, ‖iteratedFDeriv ℝ n (fun x : Herm A =>
      siegelBump π β (sandwich (a : A) (star (a : A)) x : Herm A)) 1‖ ≤
        C * (‖(a : A)‖ * ‖(↑a⁻¹ : A)‖) ^ n :=
  exists_norm_iteratedFDeriv_prod_bump_le one_le_norm_mul_norm_inv β
    (contDiffAt_siegelCoord hπ hs) (fun j n =>
      exists_norm_iteratedFDeriv_siegelCoord_le hπ hs β.rOut j n) n

end Growth

end MathlibExt.GramCoordinates
