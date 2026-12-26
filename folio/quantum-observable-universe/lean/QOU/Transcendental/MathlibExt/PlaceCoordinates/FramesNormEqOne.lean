import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Topology.Algebra.Module.FiniteDimension
import QOU.Transcendental.MathlibExt.CutoffGrowth
import QOU.Transcendental.MathlibExt.GramTriangular
import QOU.Transcendental.MathlibExt.HermitianSquares

/-!
# The derivatives of Gram–Schmidt coordinates, step 1 of 4: `Frames.norm_eq_one`

The overview is in `QOU.Transcendental.MathlibExt.PlaceCoordinates`.

Archimedean step: T3 `GramCoordinates.Frames.norm_eq_one`
-/

namespace MathlibExt.GramCoordinates

open StarDot SmoothForms
open scoped InnerProductSpace ContDiff Topology

section Gram

variable {𝕜 : Type*} [RCLike 𝕜] {N : ℕ}

variable (𝕜 N) in
/-- The orthonormal families. -/
abbrev Frames : Type _ :=
  {u : ℕ → EuclideanSpace 𝕜 (Fin N) // ∀ k < N, ∀ l < N, ⟪u k, u l⟫_𝕜 = if k = l then 1 else 0}

theorem Frames.norm_eq_one (u : Frames 𝕜 N) {k : ℕ} (hk : k < N) : ‖u.1 k‖ = 1 := by
  have h := inner_self_eq_norm_sq_to_K (𝕜 := 𝕜) (u.1 k)
  rw [u.2 k hk k hk, if_pos rfl] at h
  have h₁ : ‖u.1 k‖ ^ 2 = 1 := by exact_mod_cast h.symm
  exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).1 h₁

end Gram

end MathlibExt.GramCoordinates
