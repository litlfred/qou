import MathlibExt.CrossingMomentAlgebra
import Mathlib.Analysis.InnerProductSpace.LinearMap

/-!
# No `q`-Fock space for `q > 1`

The square of the antisymmetric two-mode vector is `2 (1 - q) ‖Ω‖²`, by
`form_antisymmetric_sq`; it is negative unless `Ω = 0`.

Archimedean step: T2 no_fock_vacuum
-/

namespace BraidKnotOctonion.QGaussian

open MathlibExt.CrossingMoments
open scoped InnerProductSpace

/-- **No `q`-Fock space for `q > 1`.**  Two modes with the `q`-commutation
relations, with creators adjoint to annihilators, have no nonzero vacuum. -/
theorem no_fock_vacuum {𝕜 V : Type*} [RCLike 𝕜] [NormedAddCommGroup V] [InnerProductSpace 𝕜 V]
    {q : ℝ} (hq : 1 < q) (a c : Fin 2 → V →ₗ[𝕜] V)
    (hadj : ∀ i x y, ⟪c i x, y⟫_𝕜 = ⟪x, a i y⟫_𝕜)
    (hcomm : ∀ i j x, a i (c j x) - (q : 𝕜) • c j (a i x) = if i = j then x else 0)
    (Ω : V) (hΩ : ∀ i, a i Ω = 0) : Ω = 0 := by
  let B : V →+ V →ₗ[𝕜] 𝕜 :=
    { toFun := fun x => (innerₛₗ 𝕜 x)
      map_zero' := map_zero _
      map_add' := map_add _ }
  have e1 : ⟪c 0 (c 1 Ω) - c 1 (c 0 Ω), c 0 (c 1 Ω) - c 1 (c 0 Ω)⟫_𝕜 =
      ((2 * (1 - q) : ℝ) : 𝕜) * ⟪Ω, Ω⟫_𝕜 := by
    push_cast
    exact form_antisymmetric_sq B (q : 𝕜) a c hadj hcomm Ω hΩ
  have h := congrArg RCLike.re e1
  rw [RCLike.re_ofReal_mul, inner_self_eq_norm_sq, inner_self_eq_norm_sq] at h
  have h1 : ‖Ω‖ ^ 2 ≤ 0 := by nlinarith [sq_nonneg ‖c 0 (c 1 Ω) - c 1 (c 0 Ω)‖, sq_nonneg ‖Ω‖]
  exact norm_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 (le_antisymm h1 (sq_nonneg _)))

end BraidKnotOctonion.QGaussian
