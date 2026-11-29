import Mathlib.Analysis.SpecialFunctions.Pow.Real
import HeckeTemperleyLieb.QIntegerCanonical

/-!
# QOU.BraidKnot.eigenvalue_product_expansion — `Λ_sym(Z, N) = q^{(Z−N)(A−1)/2} · ([2]_q/2)^{ZN}`

**Proposition** ([`prop:eigenvalue-product-expansion`](../../../quantum-observable-universe/braids-and-knots/eigenvalue-product-expansion.md)).

*For a nucleus with `Z` protons and `N` neutrons (`A = Z + N`), the
symmetric-channel eigenvalue product of the nuclear braid in the
`[2,1]` representation of `H_3(R, q)` is*

```
  Λ_sym = q^((Z−N)(A−1)/2) · ([2]_q/2)^{Z·N}.
```

The Lean encoding records the closed form as a real-valued
function of `(Z, N, q)`.

-- Ref: [leitner2026] quantum-observable-universe/braids-and-knots/eigenvalue-product-expansion.md
-/

namespace QOU.BraidKnot

/-- The q-integer `[2]_q = q + q⁻¹`. -/
noncomputable def qInt2 (q : ℝ) : ℝ := q + q⁻¹


/-- **Bridge to the canonical bracket.** The longhand `q + q⁻¹` is this site's
body and its proofs use it, so the consolidation is the identity, not an alias.
Conditional: the two agree away from `q − q⁻¹ = 0`. -/
theorem qInt2_eq_canonical (q : ℝ) (h : q - q⁻¹ ≠ 0) :
    qInt2 q = QOU.QInteger.qIntBal q 2 := (QOU.QInteger.qIntBal_two q h).symm

/-- The symmetric-channel eigenvalue product
    `Λ_sym(Z, N) = q^{(Z−N)(A−1)/2} · ([2]_q/2)^{Z·N}`. -/
noncomputable def lambdaSym (q : ℝ) (Z N : ℕ) : ℝ :=
  let A : ℕ := Z + N
  q ^ (((Z : ℝ) - N) * ((A : ℝ) - 1) / 2)
    * (qInt2 q / 2) ^ ((Z : ℕ) * (N : ℕ))

/-- **Closed form of the symmetric-channel eigenvalue product**
    ([`prop:eigenvalue-product-expansion`]). -/
-- Ref: [leitner2026] quantum-observable-universe/braids-and-knots/eigenvalue-product-expansion.md
theorem eigenvalue_product_expansion (q : ℝ) (Z N : ℕ) :
    lambdaSym q Z N
      = q ^ (((Z : ℝ) - N) * (((Z + N) : ℝ) - 1) / 2)
        * (qInt2 q / 2) ^ (Z * N) := by
  -- Definitional modulo `Nat.cast_add` (the `let A := Z + N` produces
  -- `↑(Z + N)`, the statement uses `↑Z + ↑N`).
  unfold lambdaSym
  push_cast
  ring_nf

/-- **Boundary value at `Z = N`** (isospin-symmetric).
    For `Z = N`, the `q^{(Z−N)(A−1)/2}` factor is `q^0 = 1`, so
    `Λ_sym(Z, Z) = ([2]_q/2)^{Z²}`. -/
-- Ref: [leitner2026] quantum-observable-universe/braids-and-knots/eigenvalue-product-expansion.md
theorem lambdaSym_at_isospin_symmetric (q : ℝ) (Z : ℕ) (_h_q_pos : 0 < q) :
    lambdaSym q Z Z = (qInt2 q / 2) ^ (Z * Z) := by
  simp only [lambdaSym]
  push_cast
  -- The `((Z : ℝ) - Z) * _ / 2` exponent is `0`; `q^0 = 1`.
  have h_zero : ((Z : ℝ) - Z) * (((Z : ℝ) + Z) - 1) / 2 = 0 := by ring
  rw [h_zero, Real.rpow_zero, one_mul]

/-- **Logarithmic four-term expansion** ([`prop:eigenvalue-product-expansion`]), for
    `q > 0` and `Z ≥ N`, with `ℓ = ln q`, `ℓ₂ = ln([2]_q/2)`, `A = Z + N` and
    `T = (Z − N)/2`:
    `ln|Λ_sym| = ℓ₂·A²/4 + ℓ·T·A − ℓ·T − ℓ₂·T²`.
    For `Z < N` the two terms linear in `ℓ` change sign, so the hypothesis `N ≤ Z`
    cannot be dropped when `T` is read as `|Z − N|/2`. -/
-- Ref: [leitner2026] quantum-observable-universe/braids-and-knots/eigenvalue-product-expansion.md
theorem log_lambdaSym_expansion (q : ℝ) (hq : 0 < q) (Z N : ℕ) :
    let A : ℝ := (Z : ℝ) + N
    let T : ℝ := ((Z : ℝ) - N) / 2
    Real.log |lambdaSym q Z N|
      = Real.log (qInt2 q / 2) * A ^ 2 / 4 + Real.log q * T * A
          - Real.log q * T - Real.log (qInt2 q / 2) * T ^ 2 := by
  intro A T
  have h2 : 0 < qInt2 q / 2 := by unfold qInt2; positivity
  have hpos : 0 < lambdaSym q Z N := by
    unfold lambdaSym; exact mul_pos (Real.rpow_pos_of_pos hq _) (pow_pos h2 _)
  rw [abs_of_pos hpos]
  unfold lambdaSym
  rw [Real.log_mul (Real.rpow_pos_of_pos hq _).ne' (pow_pos h2 _).ne',
    Real.log_rpow hq, Real.log_pow]
  simp only [A, T]
  push_cast
  ring

end QOU.BraidKnot
