import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The slot statistic from ring totality, without positivity (M2, Dec 4 2026)

Assumed principle 5 (P+, "the slot product is positive for every positive fugacity") selects the
exclusion statistic. This file gives a ring-level replacement that needs no order: put
`t = q⁻¹` (so `q > 1` becomes the `t`-adic regime) and ask that the slot series converge
`t`-adically at the fugacity `x = q`, the inverse of the first level `K₀ = q⁻¹`.

The exclusion slot `E(x) = ∏_m (1 + x K_m)` satisfies `E(q²x) = (1 + qx) E(x)`, the bosonic slot
`B(x) = ∏_m (1 − x K_m)⁻¹` satisfies `B(q²x)(1 − qx) = B(x)`. On coefficients, with
`P_n = ∏_{k=1}^{n} (1 − t^{2k})`:

* `excl_coeff`: `(1 − t^{2n}) e_n = t^{2n−1} e_{n−1}` gives `e_n P_n = t^{n²} e_0`;
* `bos_coeff`: `(1 − t^{2n}) b_n = t b_{n−1}` gives `b_n P_n = tⁿ b_0`;
* `excl_term_at_q`, `bos_term_at_q`: at `x = q` (`q t = 1`) the n-th terms are
  `e_{n+1} q^{n+1} P_{n+1} = t^{(n+1)n} e_0` and `b_n qⁿ P_n = b_0`;
* `levelProd_constantCoeff`: in `R⟦X⟧` (`t = X`), `P_n` has constant coefficient `1`, so it is a
  unit and the bosonic terms `b_0 / P_n` keep constant coefficient `b_0`: they do not tend to `0`
  `t`-adically, and the bosonic series diverges at `x = q`. The exclusion terms have order
  `≥ n(n − 1)`, so the exclusion series converges at `x = q`, indeed at every `x = q^d`.

The `t`-adic radius of `B` is `|q|`, the same point as its first archimedean pole `x = q`. So
"the slot is defined at every fugacity of the base ring `ℤ[q, q⁻¹]`" (the ring-valued mass of
the MassInRing ruling) forces exclusion, with no positivity and no archimedean step.

Any commutative ring. No `sorry`, no axiom.
-/

set_option autoImplicit false

namespace QOU.MTower.SlotStatisticTAdic

open Finset

variable {R : Type*} [CommRing R]

/-- `P_n = ∏_{k=1}^{n} (1 − t^{2k})`. -/
def levelProd (t : R) (n : ℕ) : R := ∏ k ∈ range n, (1 - t ^ (2 * (k + 1)))

theorem levelProd_succ (t : R) (n : ℕ) :
    levelProd t (n + 1) = levelProd t n * (1 - t ^ (2 * (n + 1))) := by
  simp [levelProd, prod_range_succ]

/-- Exclusion coefficients: `(1 − t^{2n}) e_n = t^{2n−1} e_{n−1}` for `n ≥ 1` gives
`e_n P_n = t^{n²} e_0`. -/
theorem excl_coeff (t : R) (e : ℕ → R)
    (he : ∀ n, (1 - t ^ (2 * (n + 1))) * e (n + 1) = t ^ (2 * n + 1) * e n) (n : ℕ) :
    e n * levelProd t n = t ^ (n ^ 2) * e 0 := by
  induction n with
  | zero => simp [levelProd]
  | succ n ih =>
    rw [levelProd_succ]
    have h1 : t ^ ((n + 1) ^ 2) = t ^ (n ^ 2) * t ^ (2 * n + 1) := by rw [← pow_add]; ring_nf
    rw [h1]
    linear_combination levelProd t n * he n + t ^ (2 * n + 1) * ih

/-- Bosonic coefficients: `(1 − t^{2n}) b_n = t b_{n−1}` gives `b_n P_n = tⁿ b_0`. -/
theorem bos_coeff (t : R) (b : ℕ → R)
    (hb : ∀ n, (1 - t ^ (2 * (n + 1))) * b (n + 1) = t * b n) (n : ℕ) :
    b n * levelProd t n = t ^ n * b 0 := by
  induction n with
  | zero => simp [levelProd]
  | succ n ih =>
    rw [levelProd_succ, pow_succ]
    linear_combination levelProd t n * hb n + t * ih

/-- Exclusion term at `x = q` (`q t = 1`): `e_{n+1} q^{n+1} P_{n+1} = t^{(n+1)n} e_0`. -/
theorem excl_term_at_q (q t : R) (hqt : q * t = 1) (e : ℕ → R)
    (he : ∀ n, (1 - t ^ (2 * (n + 1))) * e (n + 1) = t ^ (2 * n + 1) * e n) (n : ℕ) :
    e (n + 1) * q ^ (n + 1) * levelProd t (n + 1) = t ^ ((n + 1) * n) * e 0 := by
  have h := excl_coeff t e he (n + 1)
  have hsq : t ^ ((n + 1) ^ 2) = t ^ (n + 1) * t ^ ((n + 1) * n) := by rw [← pow_add]; ring_nf
  have hqtn : q ^ (n + 1) * t ^ (n + 1) = 1 := by rw [← mul_pow, hqt, one_pow]
  rw [hsq] at h
  linear_combination q ^ (n + 1) * h + t ^ ((n + 1) * n) * e 0 * hqtn

/-- Bosonic term at `x = q`: `b_n qⁿ P_n = b_0`. -/
theorem bos_term_at_q (q t : R) (hqt : q * t = 1) (b : ℕ → R)
    (hb : ∀ n, (1 - t ^ (2 * (n + 1))) * b (n + 1) = t * b n) (n : ℕ) :
    b n * q ^ n * levelProd t n = b 0 := by
  have h := bos_coeff t b hb n
  have hqtn : q ^ n * t ^ n = 1 := by rw [← mul_pow, hqt, one_pow]
  linear_combination q ^ n * h + b 0 * hqtn

/-- In `R⟦X⟧` with `t = X`, `P_n` has constant coefficient `1` (so it is a unit, and the bosonic
terms `b_0 P_n⁻¹` keep constant coefficient `b_0` for every `n`). -/
theorem levelProd_constantCoeff (n : ℕ) :
    PowerSeries.constantCoeff (R := R) (levelProd (PowerSeries.X : PowerSeries R) n) = 1 := by
  induction n with
  | zero => simp [levelProd]
  | succ n ih =>
    rw [levelProd_succ, map_mul, ih]
    simp

end QOU.MTower.SlotStatisticTAdic
