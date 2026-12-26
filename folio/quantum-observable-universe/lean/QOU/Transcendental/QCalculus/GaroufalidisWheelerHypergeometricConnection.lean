import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.RowEq
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.MexpNat
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.NormELtOne
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.NonResonantOfIsUnit
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.SeriesLocated

/-!
# QCalculus.GaroufalidisWheelerHypergeometricConnection — the connection formula of Theorem 1.4

Garoufalidis and Wheeler, *Modular q-holonomic modules*, Theorem 1.4, eq. (18): for the generalised
`q`-hypergeometric equation of order `r = n + 1`, the fundamental matrix `U` of solutions at `t = 0`
and the fundamental matrix `V` of solutions at `t = ∞` are related by `V⁻¹ U = M`, with `M` the
explicit matrix of theta functions `Mexp` of `GaroufalidisWheelerHypergeometric.lean`.

`connection_formula` proves this for every `n`, and for every `(z, p, τ)` at which both matrices are
given by their series and are invertible. No genericity of the parameters is assumed: invertibility
of `U` and `V` already forces them off the resonances (`nonResonant_of_isUnit`). The source cites
the formula from Gasper and Rahman, (4.5.2); the proof here is self-contained. Its parts, one
archimedean step per module:

1. **Partial fractions.** `∏ᵢ (bᵢx; q)_∞/(aᵢx; q)_∞` is the sum over its poles `x = (a_j q^m)⁻¹`
   (`infinite_partialFractions`), as the limit of the finite identity of
   `QCalculus/QPartialFractions.lean`.
2. **The Kronecker series.** `Σ_{s ∈ ℤ} t^s/(1 − A q^s) = −(q; q)³_∞ θ(At)/(θ(A) θ(t))` for
   `|q| < |t| < 1` (`kron_theta`, `kron_const`).
3. **The series on an annulus.** Put `x = q^k` in part 1, multiply by `t^k` and sum over `k ∈ ℤ`.
   The left side stops at `k = 0`, since one `bᵢ` is `q`, and is the series at `t = 0`; the right
   side is a sum of series at `t = ∞` times Kronecker series (`connection_annulus`).
4. **Continuation.** Both sides are holomorphic in `log t` on the strip where all series converge
   (`connection_disk`).
5. **Assembly.** The normalising constants give the first row of `U = V M` (`row_eq`); the other
   rows are the first at `z + iτ`, because `M` is elliptic (`Mexp_nat`).

Archimedean step: T3 connection_formula

-- Ref: [garoufalidis-wheeler-modular] §1.4, Theorem 1.4, eqs. (11)–(18).
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection

open Finset Filter Topology
open MathlibExt.QEulerSeries QOU.QCalculus.QPartialFractions
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiTheta_div_q jacobiTheta_one qPochInf)
open QOU.Core.QGammaTower (cPoch)
open QOU.Core.QPochhammerThetaTerm (tri tri_sub_one)
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_ne_zero)
open QOU.QCalculus.GaroufalidisWheelerConnection (differentiable_e pochInf_eq_zero theta_diff
  theta_product theta_shift)
open QOU.QCalculus.GaroufalidisWheelerHypergeometric

variable {n : ℕ}

/-- **Theorem 1.4, eq. (18)**, for every parameter: `V⁻¹ U = M`. -/
theorem connection_formula (z : ℂ) (p : Param n) (τ : ℂ) (hU : ULocus z p τ) (hV : VLocus z p τ) :
    (V z p τ)⁻¹ * U z p τ = Mexp z p τ := by
  have a_ne : ∀ (p : Param n) (i : Fin (n + 1)), a p i ≠ 0 := fun _ _ => e_ne_zero _
  obtain ⟨h0, hz, hθ, hUd⟩ := hU
  obtain ⟨-, hv, hVd⟩ := hV
  have hτ := norm_e_lt_one h0
  have hq := e_ne_zero τ
  have hpow : ∀ i : ℕ, e (z + i * τ) = e z * e τ ^ i := by
    intro i
    rw [e_add]; congr 1
    unfold QOU.QCalculus.GaroufalidisWheelerSlash.e
    rw [← Complex.exp_nat_mul]; congr 1; ring
  have key : U z p τ = V z p τ * Mexp z p τ := by
    ext i j
    change fSol j (z + (i : ℕ) * τ) p τ = ∑ l, gSol l (z + (i : ℕ) * τ) p τ * _
    rw [← Mexp_nat hτ z p i]
    refine row_eq hτ j (nonResonant_of_isUnit hτ hUd hVd j) ?_ ?_ (hθ i) fun l => ?_
    · rw [hpow, norm_mul, norm_pow]
      exact (mul_le_of_le_one_right (norm_nonneg _) (pow_le_one₀ (norm_nonneg _) hτ.le)).trans_lt hz
    · have := (hv i).1
      rwa [show e τ * (∏ k : Fin n, e (p.2 k)) / ((∏ k, a p k) * e (z + (i : ℕ) * τ)) =
        (∏ i, b τ p i / a p i) / e (z + (i : ℕ) * τ) by
          rw [prod_div_distrib, Fin.prod_univ_succ (b τ p), div_div]; rfl] at this
    · rw [hpow, ← mul_assoc]
      exact fun h => (numerator_ne_zero hτ hVd l).2.1 ((theta_shift_iff hq hτ (mul_ne_zero (a_ne p l) (e_ne_zero z)) i).1 h)
  rw [key, ← mul_assoc, (V z p τ).nonsing_inv_mul hVd, one_mul]

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
