import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

/-!
# Backing for `prop:eigenvalue-product-expansion`

The symmetric-channel eigenvalue product of a crossing word, built **crossing by
crossing**: in the Hoefsmit basis a crossing `c·T₁ + d·I` has symmetric eigenvalue
`c·q + d`; for pp `(1, 0)`, nn `(1, −h)` and pn `(1, −h/2)` (`h = q − q⁻¹`) these are
`q`, `q⁻¹`, `[2]_q/2`. Every pair of nucleons crosses once, so there are
`C(Z,2)` pp, `C(N,2)` nn and `Z·N` pn crossings, and

  `Λ_sym = (q)^{C(Z,2)} · (q − h)^{C(N,2)} · (q − h/2)^{ZN}
         = q^{(Z−N)(A−1)/2} · ([2]_q/2)^{ZN}`  (`= lambdaSym q Z N`),

and for real `q > 0`, with `ℓ = ln q`, `ℓ₂ = ln([2]_q/2)`, `T = (Z − N)/2`:

  `ln|Λ_sym| = ℓ₂·A²/4 + ℓ·T·A − ℓ·T − ℓ₂·T²`.

The closed form is not assumed: the left side is the crossing product.
-/

-- Ref: [leitner2026] quantum-observable-universe/mass-theory/eigenvalue-product-expansion.md

namespace QOU.MassTheory.Backing.EigenvalueProductExpansion

/-! Definitions reproduced from `QOU.BraidsAndKnots.eigenvalue_product_expansion`
(its olean in this cache is stale), so this file is self-contained. -/

/-- The `q`-integer `[2]_q = q + q⁻¹` over any field `K`. -/
def qInt2 {K : Type*} [Field K] (q : K) : K := q + q⁻¹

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

/-- The symmetric-channel eigenvalue product over any field `K`:
`Λ_sym(q; Z, N) = q^{halfCrossingExp Z N} · ([2]_q / 2)^{Z · N}`. -/
def lambdaSym {K : Type*} [Field K] (q : K) (Z N : ℕ) : K :=
  q ^ (halfCrossingExp Z N) * (qInt2 q / 2) ^ (Z * N)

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

/-- Symmetric eigenvalue `c·q + d` of a crossing `c·T₁ + d·I` (`T₁ = diag(q, −q⁻¹)`). -/
def symEig {K : Type*} [Field K] (q c d : K) : K := c * q + d

/-- Product of one symmetric eigenvalue per crossing: `C(Z,2)` pp crossings `(1, 0)`,
`C(N,2)` nn crossings `(1, −h)`, `Z·N` pn crossings `(1, −h/2)`. -/
def crossingProduct {K : Type*} [Field K] (q : K) (Z N : ℕ) : K :=
  let h := q - q⁻¹
  symEig q 1 0 ^ Z.choose 2 * symEig q 1 (-h) ^ N.choose 2 * symEig q 1 (-(h / 2)) ^ (Z * N)

theorem two_mul_choose_two (n : ℕ) : 2 * (n.choose 2 : ℤ) = (n : ℤ) * ((n : ℤ) - 1) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.choose_succ_succ, Nat.choose_one_right]; push_cast; linear_combination ih

/-- The half-crossing exponent is the pp − nn crossing excess `C(Z,2) − C(N,2)`. -/
theorem halfCrossingExp_eq (Z N : ℕ) :
    halfCrossingExp Z N = (Z.choose 2 : ℤ) - (N.choose 2 : ℤ) := by
  have h := two_mul_halfCrossingExp Z N
  have hz := two_mul_choose_two Z
  have hn := two_mul_choose_two N
  have : 2 * halfCrossingExp Z N = 2 * ((Z.choose 2 : ℤ) - (N.choose 2 : ℤ)) := by
    rw [h]; linear_combination -hz + hn
  omega

/-- **Crossing product = closed form**, over any field with `q ≠ 0`, `2 ≠ 0`. -/
theorem crossingProduct_eq_lambdaSym {K : Type*} [Field K] (q : K) (hq : q ≠ 0)
    (h2 : (2 : K) ≠ 0) (Z N : ℕ) :
    crossingProduct q Z N = lambdaSym q Z N := by
  unfold crossingProduct lambdaSym symEig qInt2
  have e1 : (1 : K) * q + 0 = q := by ring
  have e2 : (1 : K) * q + -(q - q⁻¹) = q⁻¹ := by ring
  have e3 : (1 : K) * q + -((q - q⁻¹) / 2) = (q + q⁻¹) / 2 := by field_simp; ring
  dsimp only
  rw [e1, e2, e3, halfCrossingExp_eq, zpow_sub₀ hq, zpow_natCast, zpow_natCast, inv_pow,
    div_eq_mul_inv, div_eq_mul_inv]

/-- **`prop:eigenvalue-product-expansion`.** For real `q > 0` the crossing product
equals `q^{T(A−1)}·([2]_q/2)^{ZN}` and its log has the four-term expansion. -/
theorem eigenvalue_product_expansion (q : ℝ) (hq : 0 < q) (Z N : ℕ) :
    crossingProduct q Z N = q ^ halfCrossingExp Z N * (qInt2 q / 2) ^ (Z * N) ∧
    (2 * (halfCrossingExp Z N : ℝ) = ((Z : ℝ) - N) * (((Z : ℝ) + N) - 1)) ∧
    Real.log |crossingProduct q Z N|
      = Real.log (qInt2 q / 2) * ((Z : ℝ) + N) ^ 2 / 4
        + Real.log q * (((Z : ℝ) - N) / 2) * ((Z : ℝ) + N)
        - Real.log q * (((Z : ℝ) - N) / 2)
        - Real.log (qInt2 q / 2) * (((Z : ℝ) - N) / 2) ^ 2 := by
  have hc := crossingProduct_eq_lambdaSym q hq.ne' two_ne_zero Z N
  have h2 : 0 < qInt2 q / 2 := by unfold qInt2; positivity
  refine ⟨hc, ?_, ?_⟩
  · have := congrArg (Int.cast : ℤ → ℝ) (two_mul_halfCrossingExp Z N)
    push_cast at this; linarith
  rw [hc]
  unfold lambdaSym
  rw [abs_of_pos (mul_pos (zpow_pos hq _) (pow_pos h2 _)),
    Real.log_mul (zpow_pos hq _).ne' (pow_pos h2 _).ne', Real.log_zpow, Real.log_pow]
  have h := log_lambdaSym_expansion_alg (Real.log q) (Real.log (qInt2 q / 2)) Z N
  dsimp only at h
  rw [mul_comm _ (Real.log q), mul_comm _ (Real.log (qInt2 q / 2))]
  exact h

end QOU.MassTheory.Backing.EigenvalueProductExpansion
