import QOU.Transcendental.MathlibExt.SiegelBump.IsSiegelOfSiegelBumpNeZero

/-!
# A bump function on a Siegel set, step 4 of 12: `norm_le_abs_re_add_abs_im`

The overview is in `QOU.Transcendental.MathlibExt.SiegelBump`.

Archimedean step: T3 `GramCoordinates.norm_le_abs_re_add_abs_im`
-/

namespace MathlibExt.GramCoordinates

open StarDot SmoothForms HermitianSquares
open scoped InnerProductSpace ContDiff Topology

variable {ι : Type} {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {N : ℕ}

section Defs

variable {A : Type} [NormedRing A] (π : ∀ i, A →+* Op (𝕜 i) N)

variable {π}

theorem norm_le_abs_re_add_abs_im {𝕜 : Type*} [RCLike 𝕜] (z : 𝕜) :
    ‖z‖ ≤ |RCLike.re z| + |RCLike.im z| := by
  refine (sq_le_sq₀ (norm_nonneg _) (by positivity)).1 ?_
  rw [RCLike.norm_sq_eq_def, add_sq, sq_abs, sq_abs]
  nlinarith [mul_nonneg (abs_nonneg (RCLike.re z)) (abs_nonneg (RCLike.im z))]

end Defs

end MathlibExt.GramCoordinates
