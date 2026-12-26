/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.IharaBass.WalkCount

/-!
# Newton's identities for the Ihara determinant

Write `det(1 − uB) = Σ_m c_m u^m` (the reciprocal Ihara zeta function) and let `N_k` be the number
of closed non-backtracking walks of length `k` (`trace_hashimoto_pow`). Then for every `m ≥ 1`

`m · c_m + Σ_{k=1}^{m} c_{m−k} · N_k = 0`

over any commutative ring (`ihara_newton`). The coefficients of `det(1 − uB)` are therefore
determined recursively by the walk counts, with no logarithm and no division: over a
`ℚ`-algebra the recursion is equivalent to `det(1 − uB) = exp(−Σ_k N_k u^k / k)`, the
walk form of `Z(u)⁻¹`.

The proof is Newton's identities for `det(1 − uM)` (`newton_coeff_relOp`, from Jacobi's formula
and the geometric series of `(1 − uM)`, in the bridge file).
-/

namespace IharaBass

variable {R : Type*} [CommRing R] {V E : Type*} [Fintype V] [DecidableEq V] [Fintype E]
  [DecidableEq E]

namespace Graph

variable (G : Graph V E)

omit [Fintype V] in
/-- **Newton's identities for the Ihara determinant.** With `c_m` the coefficients of
`det(1 − uB)` and `N_k = #{closed non-backtracking walks of length k}`:
`m c_m + Σ_{k=1}^{m} c_{m−k} N_k = 0` for every `m ≥ 1`. -/
theorem ihara_newton (m : ℕ) (hm : 1 ≤ m) :
    (m : R) * (LinearMap.det
        (1 - (Polynomial.X : Polynomial R) • G.hashimoto (Polynomial R))).coeff m +
      ∑ k ∈ Finset.range m,
        (LinearMap.det (1 - (Polynomial.X : Polynomial R) • G.hashimoto (Polynomial R))).coeff
            (m - (k + 1)) *
          ((Finset.univ.filter fun w : Fin (k + 1 + 1) → E =>
            w 0 = w (Fin.last (k + 1)) ∧ G.IsNBWalk w).card : R) = 0 := by
  have h := newton_coeff_relOp G.Follows (G.hashimoto R) (G.hashimoto (Polynomial R))
    (G.hashimoto_apply_ite) (G.hashimoto_apply_ite) m hm
  simp_rw [trace_hashimoto_pow] at h
  exact h

end Graph

end IharaBass
