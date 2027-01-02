import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Algebra.Basic

/-!
# Levels of `F E` on a weight sector: `[j][j+1] − [μ][μ+1] = [j−μ][j+μ+1]`

On the spin-`j` module of `U_q(su(2))` the `q`-Casimir acts as `[j][j+1]`
(`rem:q-casimir-eigenvalue`). On a vector of weight `μ` its `K`-part is `[μ][μ+1]`,
so `F E` acts there as the difference. The identity below is the denominator-free form of

  `[a][a+1] − [b][b+1] = [a−b][a+b+1]`,

multiplied by `(q − q⁻¹)²`. Put `A = q^(a−b)` and `B = q^(a+b+1)`: then
`A B = q^(2a+1)` and `B A⁻¹ = q^(2b+1)`, and
`(q^n − q^(−n))(q^(n+1) − q^(−n−1)) = q^(2n+1) + q^(−2n−1) − (q + q⁻¹)`.

Read for the charged Dirac operator on the sphere: with `k = j − μ` and charge `N = 2μ + 1`,
the level is `[k][k+N]`. Unit charge (`μ = 0`) gives `[k][k+1]`. No `sorry`.
-/

namespace QOU.BraidsAndKnots.ChargedSphereLevels

variable {R : Type*} [CommRing R]

/-- The Laurent identity behind `[a][a+1] − [b][b+1] = [a−b][a+b+1]`. -/
theorem level_difference (A B : Rˣ) :
    ((A : R) - (A⁻¹ : Rˣ)) * ((B : R) - (B⁻¹ : Rˣ)) =
      (((A * B : Rˣ) : R) + ((A * B)⁻¹ : Rˣ)) - (((B * A⁻¹ : Rˣ) : R) + ((B * A⁻¹)⁻¹ : Rˣ)) := by
  simp only [Units.val_mul, mul_inv_rev, inv_inv]
  ring

/-- The cleared `q`-integer product: `(x − x⁻¹)(x·q − (x·q)⁻¹) = x²q + (x²q)⁻¹ − (q + q⁻¹)`,
with `x = q^n`. -/
theorem cleared_product (x q : Rˣ) :
    ((x : R) - (x⁻¹ : Rˣ)) * (((x * q : Rˣ) : R) - ((x * q)⁻¹ : Rˣ)) =
      (((x * x * q : Rˣ) : R) + ((x * x * q)⁻¹ : Rˣ)) - ((q : R) + (q⁻¹ : Rˣ)) := by
  simp only [Units.val_mul, mul_inv_rev]
  have hx : (x : R) * (x⁻¹ : Rˣ) = 1 := x.mul_inv
  have hq : (q : R) * (q⁻¹ : Rˣ) = 1 := q.mul_inv
  linear_combination (-(q : R) - ((q⁻¹ : Rˣ) : R)) * hx

/-- With the star `E* = q⁻¹ F K` (forced up to the scale of `E` by the book's coproduct
`ΔE = E ⊗ K + 1 ⊗ E`), `E* E = q⁻¹ F K E = q F E K`: on weight `μ` (`K = q^(2μ)`) this is
`q^(2μ+1) F E`, so unit charge (`μ = 0`) gives `q [k][k+1]`. Any ring; `q` a central unit
given as an element of a commutative ring acting by scalars. -/
theorem star_level {A S : Type*} [Ring A] [CommRing S] [Algebra S A] (q : Sˣ) (E F K : A)
    (hKE : K * E = ((q : S) ^ 2) • (E * K)) :
    ((q⁻¹ : Sˣ) : S) • (F * K * E) = (q : S) • (F * E * K) := by
  rw [mul_assoc F K E, hKE, mul_smul_comm, smul_smul, ← mul_assoc]
  congr 1
  rw [pow_two, ← mul_assoc, Units.inv_mul, one_mul]

end QOU.BraidsAndKnots.ChargedSphereLevels
