/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import CompactQuantumMetrics.OqSU2LittleQJacobiBasis

/-!
# Statement bundle: the little q-Jacobi basis of the Cartan block

`little_q_jacobi_basis_statement` (`prop:oq-su2-little-q-jacobi-basis`) collects the results of
`OqSU2LittleQJacobiBasis.lean`: the eigenpolynomials `p_n` of `L = X₊X₋` on `K[ζ]`, `ζ = βγ`,
have degree `n` with nonzero leading coefficient, span `K[ζ]`, and are orthogonal for the Haar
state with nonzero norms. No new mathematics.
-/

namespace QOU.AlgebraicSubstrate.OqSU2

open Polynomial

variable {K : Type*} [CommRing K] [IsDomain K] (q : Kˣ)

/-- The little q-Jacobi polynomials form an orthogonal eigenbasis of the Cartan block. -/
theorem little_q_jacobi_basis_statement
    (hu : ∀ m : ℕ, IsUnit (1 - ((q : K) * q) ^ (m + 1))) :
    (∀ n, lap q (ev q (jacobiPoly q n)) = lam q n • ev q (jacobiPoly q n)) ∧
    (∀ n, jacobiPoly q n ∈ degreeLT K (n + 1) ∧ (jacobiPoly q n).coeff n ≠ 0) ∧
    Submodule.span K (Set.range (jacobiPoly q)) = ⊤ ∧
    (∀ m n : ℕ, m ≠ n → haarState q (ev q (jacobiPoly q m) * ev q (jacobiPoly q n)) = 0) ∧
    (∀ n, haarState q (ev q (jacobiPoly q n) * ev q (jacobiPoly q n)) ≠ 0) :=
  ⟨lap_ev_jacobiPoly q,
    fun n => ⟨jacobiPoly_mem q n, (coeff_jacobiPoly_isUnit_of_one_sub q hu n).ne_zero⟩,
    jacobiPoly_span q hu, fun _ _ h => haarState_jacobiPoly_orthogonal q hu h,
    fun n => (haarState_jacobiPoly_sq_isUnit q hu n).ne_zero⟩

end QOU.AlgebraicSubstrate.OqSU2
