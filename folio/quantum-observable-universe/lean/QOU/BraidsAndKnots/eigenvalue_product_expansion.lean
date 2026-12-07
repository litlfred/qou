import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import HeckeTemperleyLieb.QIntegerCanonical

/-!
# QOU.BraidKnot.eigenvalue_product_expansion — Algebraic `[Field K]` Core (`qou-dk7p`)

**Proposition** ([`prop:eigenvalue-product-expansion`](../../../quantum-observable-universe/braids-and-knots/eigenvalue-product-expansion.md)).

For any naturals `Z, N` (`A = Z + N`), `(Z − N)(A − 1)` is **always even**, so the
half-crossing exponent `halfCrossingExp Z N := ((Z : ℤ) − N) * ((Z : ℤ) + N − 1) / 2`
is an exact integer `ℤ` (`2 * halfCrossingExp Z N = (Z − N)(Z + N − 1)`). Hence the
symmetric-channel eigenvalue product

  `Λ_sym(q; Z, N) = q^{halfCrossingExp Z N} · ([2]_q / 2)^{Z · N}`

lives over **any field `K`** via integer power `zpow` (zero `Real.rpow`!). Likewise
the four-term logarithmic decomposition is an exact polynomial identity over any
characteristic-zero field `K` in the logarithmic ring symbols `(ℓ, ℓ₂)`.

The `ℝ` `Real.rpow` / `Real.log` specialisation (`log_lambdaSym_expansion`) lives in
`QOU.Transcendental.BraidsAndKnots.EigenvalueProductExpansionReal`.

-- Ref: [leitner2026] quantum-observable-universe/braids-and-knots/eigenvalue-product-expansion.md
-/

namespace QOU.BraidKnot

/-- The `q`-integer `[2]_q = q + q⁻¹` over any field `K`. -/
def qInt2 {K : Type*} [Field K] (q : K) : K := q + q⁻¹

/-- **Bridge to the canonical bracket.** -/
theorem qInt2_eq_canonical {K : Type*} [Field K] (q : K) (h : q - q⁻¹ ≠ 0) :
    qInt2 q = QOU.QInteger.qIntBal q 2 := (QOU.QInteger.qIntBal_two q h).symm

/-- Exact integer exponent `((Z − N)(Z + N − 1)) / 2 : ℤ`. -/
def halfCrossingExp (Z N : ℕ) : ℤ :=
  ((Z : ℤ) - N) * ((Z : ℤ) + N - 1) / 2

/-- `(Z − N)` and `(Z + N − 1)` always have opposite parity, so their product is even
and `2 * halfCrossingExp Z N = (Z − N)(Z + N − 1)` identically in `ℤ`. -/
theorem two_mul_halfCrossingExp (Z N : ℕ) :
    2 * halfCrossingExp Z N = ((Z : ℤ) - N) * ((Z : ℤ) + N - 1) := by
  unfold halfCrossingExp
  have heven : Even (((Z : ℤ) - N) * ((Z : ℤ) + N - 1)) := by
    rcases Int.even_or_odd ((Z : ℤ) - N) with ⟨k, hk⟩ | ⟨k, hk⟩
    · refine ⟨k * ((Z : ℤ) + N - 1), ?_⟩
      rw [hk]; ring
    · refine ⟨((Z : ℤ) - N) * (k + N), ?_⟩
      have hsum : (Z : ℤ) + N - 1 = 2 * (k + N) := by omega
      rw [hsum]; ring
  rcases heven with ⟨m, hm⟩
  rw [show m + m = 2 * m by ring] at hm
  rw [hm, Int.mul_ediv_cancel_left _ (by decide)]

/-- At `Z = N`, `halfCrossingExp Z Z = 0`. -/
theorem halfCrossingExp_self (Z : ℕ) : halfCrossingExp Z Z = 0 := by
  unfold halfCrossingExp
  simp

/-- The symmetric-channel eigenvalue product over any field `K`:
`Λ_sym(q; Z, N) = q^{halfCrossingExp Z N} · ([2]_q / 2)^{Z · N}`. -/
def lambdaSym {K : Type*} [Field K] (q : K) (Z N : ℕ) : K :=
  q ^ (halfCrossingExp Z N) * (qInt2 q / 2) ^ (Z * N)

/-- **Closed form of the symmetric-channel eigenvalue product** over `[Field K]`. -/
-- Ref: [leitner2026] quantum-observable-universe/braids-and-knots/eigenvalue-product-expansion.md
theorem eigenvalue_product_expansion {K : Type*} [Field K] (q : K) (Z N : ℕ) :
    lambdaSym q Z N = q ^ (halfCrossingExp Z N) * (qInt2 q / 2) ^ (Z * N) := rfl

/-- **Boundary value at `Z = N`** (isospin-symmetric) over `[Field K]`. -/
-- Ref: [leitner2026] quantum-observable-universe/braids-and-knots/eigenvalue-product-expansion.md
theorem lambdaSym_at_isospin_symmetric {K : Type*} [Field K] (q : K) (Z : ℕ) :
    lambdaSym q Z Z = (qInt2 q / 2) ^ (Z * Z) := by
  unfold lambdaSym
  rw [halfCrossingExp_self, zpow_zero, one_mul]

/-- **Algebraic four-term logarithmic expansion** over any characteristic-zero field `K`
in the logarithmic ring symbols `ℓ` (`ln q`) and `ℓ₂` (`ln([2]_q/2)`). -/
-- Ref: [leitner2026] quantum-observable-universe/braids-and-knots/eigenvalue-product-expansion.md
theorem log_lambdaSym_expansion_alg {K : Type*} [Field K] [CharZero K]
    (ell ell2 : K) (Z N : ℕ) :
    let A : K := (Z : K) + N
    let T : K := ((Z : K) - N) / 2
    ell * (halfCrossingExp Z N : K) + ell2 * ((Z * N : ℕ) : K)
      = ell2 * A ^ 2 / 4 + ell * T * A - ell * T - ell2 * T ^ 2 := by
  intro A T
  have h2 : (2 : K) ≠ 0 := by norm_num
  have h4 : (4 : K) ≠ 0 := by norm_num
  have hexp : (halfCrossingExp Z N : K) = T * (A - 1) := by
    have hZ := congrArg (Int.cast : ℤ → K) (two_mul_halfCrossingExp Z N)
    push_cast at hZ
    simp only [A, T]
    field_simp
    linear_combination hZ
  have hZN : ((Z * N : ℕ) : K) = A ^ 2 / 4 - T ^ 2 := by
    simp only [A, T]
    push_cast
    field_simp
    ring
  rw [hexp, hZN]
  ring

end QOU.BraidKnot
