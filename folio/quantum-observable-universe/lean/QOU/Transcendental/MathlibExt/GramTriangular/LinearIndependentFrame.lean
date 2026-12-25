import QOU.Transcendental.MathlibExt.GramTriangular.InnerStdVec

/-!
# The Gram–Schmidt coordinates of a product, step 2 of 3: `linearIndependent_frame`

The overview is in `QOU.Transcendental.MathlibExt.GramTriangular`.

Archimedean step: T3 `GramCoordinates.linearIndependent_frame`
-/

namespace MathlibExt.GramCoordinates

open StarDot
open scoped InnerProductSpace ContDiff

variable {𝕜 : Type*} [RCLike 𝕜] {N : ℕ}

theorem linearIndependent_frame {u : ℕ → EuclideanSpace 𝕜 (Fin N)}
    (hu : ∀ k < N, ∀ l < N, ⟪u k, u l⟫_𝕜 = if k = l then 1 else 0)
    (S : (Op 𝕜 N)ˣ) :
    LinearIndependent 𝕜 fun j : Fin N => frame u (S : Op 𝕜 N) j := by
  have h₁ : LinearIndependent 𝕜 fun j : Fin N => u j :=
    (orthonormal_iff_ite.2 fun k l : Fin N => (hu k k.2 l l.2).trans
      (by simp only [Fin.ext_iff])).linearIndependent
  refine (h₁.map' (S : Op 𝕜 N).toLinearMap ?_).map'
    (WithLp.linearEquiv 2 𝕜 (Fin N → 𝕜)).toLinearMap (LinearEquiv.ker _)
  refine LinearMap.ker_eq_bot.2 (Function.LeftInverse.injective (g := (↑S⁻¹ : Op 𝕜 N)) fun x => ?_)
  exact DFunLike.congr_fun (S.inv_mul) x

end MathlibExt.GramCoordinates
