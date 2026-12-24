import QOU.Transcendental.MathlibExt.GramCoordinates

/-!
# The Gram–Schmidt coordinates of a product, step 1 of 3: `inner_stdVec`

The overview is in `QOU.Transcendental.MathlibExt.GramTriangular`.

Archimedean step: T3 `GramCoordinates.inner_stdVec`
-/

namespace MathlibExt.GramCoordinates

open StarDot
open scoped InnerProductSpace ContDiff

variable {𝕜 : Type*} [RCLike 𝕜] {N : ℕ}

variable (𝕜 N) in
/-- The operators on `𝕜ᴺ`. -/
abbrev Op : Type _ := EuclideanSpace 𝕜 (Fin N) →L[𝕜] EuclideanSpace 𝕜 (Fin N)

/-- The positive operator `T* T`. -/
noncomputable def normSq (T : (Op 𝕜 N)ˣ) : Op 𝕜 N := star (T : Op 𝕜 N) * (T : Op 𝕜 N)

theorem inner_stdVec {k l : ℕ} (hk : k < N) :
    ⟪stdVec 𝕜 N k, stdVec 𝕜 N l⟫_𝕜 = if k = l then 1 else 0 := by
  rw [stdVec, dif_pos hk, EuclideanSpace.inner_single_left, map_one, one_mul, stdVec]
  split_ifs with h₁ h₂ h₂
  · subst h₂
    simp
  · simp [Fin.ext_iff, h₂]
  · omega
  · rfl

end MathlibExt.GramCoordinates
