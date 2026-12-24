import QOU.Transcendental.MathlibExt.GramCoordinates.GramStarMul

/-!
# Gram–Schmidt coordinates of a positive operator, step 2 of 3: `len_star_mul`

The overview is in `QOU.Transcendental.MathlibExt.GramCoordinates`.

Archimedean step: T3 `GramCoordinates.len_star_mul`
-/

namespace MathlibExt.GramCoordinates

open StarDot
open scoped InnerProductSpace ContDiff

variable {𝕜 : Type*} [RCLike 𝕜] {N : ℕ}

/-- The squared length of the `k`-th Gram–Schmidt vector. -/
noncomputable def len (u : ℕ → EuclideanSpace 𝕜 (Fin N))
    (y : EuclideanSpace 𝕜 (Fin N) →L[𝕜] EuclideanSpace 𝕜 (Fin N)) (k : ℕ) : 𝕜 :=
  gramRow (gram u y) k k

/-- The Gram–Schmidt coefficients. -/
noncomputable def coord (u : ℕ → EuclideanSpace 𝕜 (Fin N))
    (y : EuclideanSpace 𝕜 (Fin N) →L[𝕜] EuclideanSpace 𝕜 (Fin N)) (k l : ℕ) : 𝕜 :=
  (gramRow (gram u y) k k)⁻¹ * gramRow (gram u y) k l

/-- The squared lengths and the coefficients of the frame `S (u j)`. -/
theorem len_star_mul {u : ℕ → EuclideanSpace 𝕜 (Fin N)}
    {S : EuclideanSpace 𝕜 (Fin N) →L[𝕜] EuclideanSpace 𝕜 (Fin N)}
    (h : LinearIndependent 𝕜 fun j : Fin N => frame u S j) {k : ℕ} (hk : k < N) :
    len u (star S * S) k = dot (gs (frame u S) k) (gs (frame u S) k) := by
  rw [len, gram_star_mul, gramRow_dot _ (fun m hm => (isUnit_dot_gs h hm).1) hk,
    dot_gs_v_self _ fun m hm => (isUnit_dot_gs h (hm.trans hk)).1]

end MathlibExt.GramCoordinates
