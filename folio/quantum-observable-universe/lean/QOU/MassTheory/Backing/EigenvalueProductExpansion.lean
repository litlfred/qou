import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.Ring.Parity
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Backing for `prop:eigenvalue-product-expansion` (ring part)

The symmetric-channel eigenvalue product of a crossing word, built **crossing by
crossing**: in the Hoefsmit basis a crossing `c·T₁ + d·I` has symmetric eigenvalue
`c·q + d`; for pp `(1, 0)`, nn `(1, −h)` and pn `(1, −h/2)` (`h = q − q⁻¹`) these are
`q`, `q⁻¹`, `[2]_q/2`. Every pair of nucleons crosses once, so there are
`C(Z,2)` pp, `C(N,2)` nn and `Z·N` pn crossings, and

  `Λ_sym = (q)^{C(Z,2)} · (q − h)^{C(N,2)} · (q − h/2)^{ZN}
         = q^{(Z−N)(A−1)/2} · ([2]_q/2)^{ZN}`.

Ring first (§7c): over any commutative ring with `q` a unit, and with no `2` inverted
(divided-power rule): each pn crossing is recorded doubled, `2·(1, −h/2) = (2, −h)`, with
eigenvalue `2q − h = [2]_q`, so the ring statement is the identity for `2^{ZN} Λ_sym`
(`crossingProductTwo_eq`). The four-term logarithmic expansion is stated in the
logarithmic ring symbols `ℓ = ln q`, `ℓ₂ = ln([2]_q/2)` with its denominator `4` cleared
(`log_lambdaSym_expansion_alg`). The real specialisation `q > 0` with `Real.log` is
`QOU.Transcendental.MassTheory.Backing.EigenvalueProductExpansion`.
-/

-- Ref: [leitner2026] quantum-observable-universe/mass-habiro-plancherel/eigenvalue-product-expansion.md

namespace QOU.MassTheory.Backing.EigenvalueProductExpansion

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

section Ring

variable {R : Type*} [CommRing R]

/-- The `q`-integer `[2]_q = q + q⁻¹` of a unit `q`. -/
def qInt2 (q : Rˣ) : R := q + ↑q⁻¹

/-- Symmetric eigenvalue `c·q + d` of a crossing `c·T₁ + d·I` (`T₁ = diag(q, −q⁻¹)`). -/
def symEig (q c d : R) : R := c * q + d

/-- Product of one symmetric eigenvalue per crossing, the pn crossings doubled:
`C(Z,2)` pp crossings `(1, 0)`, `C(N,2)` nn crossings `(1, −h)`, `Z·N` pn crossings
`2·(1, −h/2) = (2, −h)`. This is `2^{ZN} · Λ_sym`, with no `2` inverted. -/
def crossingProductTwo (q : Rˣ) (Z N : ℕ) : R :=
  let h : R := q - ↑q⁻¹
  symEig (q : R) 1 0 ^ Z.choose 2 * symEig (q : R) 1 (-h) ^ N.choose 2 *
    symEig (q : R) 2 (-h) ^ (Z * N)

/-- The closed form `2^{ZN} Λ_sym = q^{halfCrossingExp Z N} · [2]_q^{Z·N}`. -/
def lambdaSymTwo (q : Rˣ) (Z N : ℕ) : R :=
  ((q ^ halfCrossingExp Z N : Rˣ) : R) * qInt2 q ^ (Z * N)

/-- **Crossing product = closed form**, over any commutative ring with `q` a unit. -/
theorem crossingProductTwo_eq (q : Rˣ) (Z N : ℕ) :
    crossingProductTwo q Z N = lambdaSymTwo q Z N := by
  unfold crossingProductTwo lambdaSymTwo symEig qInt2
  have e1 : (1 : R) * q + 0 = q := by ring
  have e2 : (1 : R) * q + -((q : R) - ↑q⁻¹) = ↑q⁻¹ := by ring
  have e3 : (2 : R) * q + -((q : R) - ↑q⁻¹) = q + ↑q⁻¹ := by ring
  dsimp only
  rw [e1, e2, e3, halfCrossingExp_eq, zpow_sub, zpow_natCast, zpow_natCast, ← inv_pow,
    Units.val_mul, Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val]

/-- **Algebraic four-term logarithmic expansion** over any commutative ring, in the
logarithmic ring symbols `ℓ` (`ln q`) and `ℓ₂` (`ln([2]_q/2)`), with `A = Z + N`,
`2T = Z − N` and the denominator `4` cleared:
`4 (ℓ·e + ℓ₂·ZN) = ℓ₂ A² + 2ℓ (2T) A − 2ℓ (2T) − ℓ₂ (2T)²`, i.e.
`ℓ·e + ℓ₂·ZN = ℓ₂A²/4 + ℓTA − ℓT − ℓ₂T²`. -/
-- Ref: [leitner2026] quantum-observable-universe/braids-and-knots/eigenvalue-product-expansion.md
theorem log_lambdaSym_expansion_alg (ell ell2 : R) (Z N : ℕ) :
    4 * (ell * (halfCrossingExp Z N : R) + ell2 * ((Z * N : ℕ) : R))
      = ell2 * ((Z : R) + N) ^ 2 + 2 * ell * ((Z : R) - N) * ((Z : R) + N)
        - 2 * ell * ((Z : R) - N) - ell2 * ((Z : R) - N) ^ 2 := by
  have hZ := congrArg (Int.cast : ℤ → R) (two_mul_halfCrossingExp Z N)
  push_cast at hZ ⊢
  linear_combination (2 * ell) * hZ

end Ring

end QOU.MassTheory.Backing.EigenvalueProductExpansion
