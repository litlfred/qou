/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SelfDualityMatrix.ExistsEvalRegular

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Proposition 3.1: the self-duality of the `q`-hypergeometric equation

`U(t, a, b, q)` is the matrix of the solutions of the equation at `t = 0`, moved by powers of `q`:
`wronskCont z p τ` is `U` at `t = e(z)`, `a_i = e(p.1 i)`, `b_j = e(p.2 j)`, `q = e(τ)` for
`Im τ > 0`, and `lowerWronsk z p (-τ)` is `U(t, a, b, q⁻¹)`. The matrix `A(t, a, b, q)` of the
equation has the entries `companionRow (hypCoeff t a b q)`.

There is one invertible matrix `Q` with entries in `RatRing n`, a subring of the field of the
rational functions in `t, a, b, q`, such that

* (118): `A(t, a, b, q)ᵀ Q(q t, a, b, q) = Q(t, a, b, q) A(q t, a, b, q⁻¹)`. This is the
  isomorphism (117) of the two dual modules, written in their bases;
* (119): `U(t, a, b, q)ᵀ Q(t, a, b, q) U(t, a, b, q⁻¹) diag(1, -1, …, -1) = 1` at every regular
  point with `|q| < 1`.

Equation (118) alone holds over any commutative ring in which the denominators are units:
`MathlibExt.QDifference.exists_selfDuality`.

Archimedean step: T3 `garoufalidis_wheeler_proposition_3_1`

The result is also due, after a change of variables, to Beukers and Jouhet.

-- Ref: [garoufalidis-wheeler-modular] §3.2, Proposition 3.1.
-/

open Finset

open Polynomial (aeval aeval_eq_sum_range')

open MathlibExt.QPochhammerTheta

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

open MathlibExt.QDifference Module.End

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

variable {n : ℕ}

/-- **Proposition 3.1** of Garoufalidis–Wheeler. One matrix `Q` of
rational functions in `t, a, b, q`, invertible, satisfies equation (118) as rational functions and
equation (119) at every regular point.

Cited result: modularqholonomicmodules#proposition:3.1 -/
theorem garoufalidis_wheeler_proposition_3_1 (n : ℕ) :
    ∃ Q Q' : Fin (n + 1) → Fin (n + 1) → RatRing n,
      (∀ i j, ∑ k, Q i k * Q' k j = if i = j then 1 else 0) ∧
      (∀ i j, ∑ k, Q' i k * Q k j = if i = j then 1 else 0) ∧
      (∀ i j, ∑ k, companionRow (hypCoeff (ratT : RatRing n) (paramA (n := n)) paramB paramQ) k i *
          shift (Q k j)
        = ∑ k, Q i k * companionRow
          (hypCoeff ((paramQ : (ParamRing n)ˣ) • (ratT : RatRing n)) (paramA (n := n))
            paramB paramQ⁻¹) k j) ∧
      ∀ (z τ : ℂ) (p : Param n), 0 < τ.im → RegularStrip z p τ → PrefactorRegular z p τ →
        ∃ ψ : RatRing n →+* ℂ,
          (ψ (algebraMap (ParamRing n) (RatRing n) ((paramQ : (ParamRing n)ˣ) : ParamRing n))
              = e τ ∧
            (∀ i, ψ (algebraMap (ParamRing n) (RatRing n) (paramA i)) = e (p.1 i)) ∧
            (∀ j, ψ (algebraMap (ParamRing n) (RatRing n) (paramB j)) = e (p.2 j)) ∧
            ψ ratT = e z) ∧
          ∀ i j, ∑ k, entry (wronskCont z p τ) k i * ∑ l, ψ (Q k l) *
            (entry (lowerWronsk z p (-τ)) l j * dualitySign ℂ j) = if i = j then 1 else 0 := by
  obtain ⟨Q, Q', h1, h2, h3, h4⟩ := exists_duality_matrix (n := n) (shift (n := n))
    (q := paramQ) (t := ratT) shift_ratT (α := paramA) (β := paramB) ratT_unit ratT_unit₁ ratT_unit₂
    paramA_unit paramB_unit paramAB_unit paramAQB_unit
  refine ⟨Q, Q', h1, h2, h3, fun z τ p hτ hr hE => ?_⟩
  obtain ⟨ψ, hq, ha, hb, ht⟩ := exists_eval_regular hτ hr
  exact ⟨ψ, ⟨hq, ha, hb, ht⟩, h4 z τ p hτ hr hE ψ hq ha hb ht⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
