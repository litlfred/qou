import QOU.Transcendental.MathlibExt.GramCoordinates.LenStarMul

/-!
# Gram–Schmidt coordinates of a positive operator

For a positive operator `y` on `𝕜ᴺ` and a frame `u`, the Gram–Schmidt recursion for the products
`⟪u k, y (u l)⟫` gives the squared lengths and the coefficients of the Gram–Schmidt vectors of the
frame `S (u j)` when `y = S* S`.

* `GramCoordinates.len`, `GramCoordinates.coord`: the squared lengths and the coefficients.
* `GramCoordinates.len_star_mul`, `GramCoordinates.coord_star_mul`: their values for `y = S* S`.

Archimedean step: T1 `GramCoordinates.coord_star_mul`
-/

namespace MathlibExt.GramCoordinates

open StarDot
open scoped InnerProductSpace ContDiff

variable {𝕜 : Type*} [RCLike 𝕜] {N : ℕ}

theorem coord_star_mul {u : ℕ → EuclideanSpace 𝕜 (Fin N)}
    {S : EuclideanSpace 𝕜 (Fin N) →L[𝕜] EuclideanSpace 𝕜 (Fin N)}
    (h : LinearIndependent 𝕜 fun j : Fin N => frame u S j) {k : ℕ} (hk : k < N) (l : ℕ) :
    coord u (star S * S) k l = coef (gs (frame u S) k) (frame u S l) := by
  have h₁ := len_star_mul h hk
  rw [len] at h₁
  rw [coord, h₁, gram_star_mul, gramRow_dot _ (fun m hm => (isUnit_dot_gs h hm).1) hk, coef,
    Ring.inverse_eq_inv']

end MathlibExt.GramCoordinates
