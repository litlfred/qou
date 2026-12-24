import QOU.Transcendental.MathlibExt.SiegelBump.SiegelCoordSmul

/-!
# A bump function on a Siegel set, step 7 of 12: `siegelBump_smul`

The overview is in `QOU.Transcendental.MathlibExt.SiegelBump`.

Archimedean step: T3 `GramCoordinates.siegelBump_smul`
-/

namespace MathlibExt.GramCoordinates

open StarDot SmoothForms HermitianSquares
open scoped InnerProductSpace ContDiff Topology

variable {ι : Type} {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {N : ℕ}

section Scaling

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] {π : ∀ i, A →+* Op (𝕜 i) N}
  (hπ : ∀ i a, ‖π i a‖ ≤ ‖a‖)
include hπ

theorem siegelBump_smul [Fintype ι] (β : ContDiffBump (0 : ℝ)) {r : ℝ} (hr : r ≠ 0) {x : A}
    (hx : IsUnit x) : siegelBump π β (r • x) = siegelBump π β x :=
  Finset.prod_congr rfl fun j _ => congrArg β (siegelCoord_smul hπ hr hx j)

end Scaling

end MathlibExt.GramCoordinates
