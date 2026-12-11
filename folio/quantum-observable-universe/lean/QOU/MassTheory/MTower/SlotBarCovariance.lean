import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Premise `P_f` from the framing levels alone (M2, Dec 4 2026)

`prop:mtower-verma-origin` asks that the slot functional be bar covariant: its power-series
coefficients are invariant under `q ↦ q⁻¹`. This file proves that this holds for the slot built on
the derived framing levels `K_m = q^{-(2m+1)}` (`FramingLevels.lean`), for **either** slot
statistic, so premise `P_f` does not use positivity of the slot product (P+, the exclusion
statistic).

Coefficient of `xⁿ` in `h Σ_m ℓ(x K_m)`, with `ℓ(y) = ln(1 + y)` (exclusion) or
`ℓ(y) = −ln(1 − y)` (bosonic), is `s^(n+1)/n · c_n` with `s = −1` or `s = 1`, and
`c_n = h Σ_m q^{-n(2m+1)}`. The sign `s` does not involve `q`.

* `levels_partial_sum`: `(1 − t^{2n}) Σ_{m<M} t^{n(2m+1)} = tⁿ (1 − t^{2nM})` in any commutative
  ring. The limit `M → ∞` (`t = q⁻¹`, `|t| < 1` or `t`-adically) is the one archimedean (or
  `t`-adic) step; it is not taken here.
* `slot_coeff_eq`: if the level sum `S` satisfies `(1 − q^{-2n}) S = q^{-n}`, then `c = h S`
  satisfies `c (qⁿ − q⁻ⁿ) = q − q⁻¹`, i.e. `c = 1/[n]_q`.
* `slot_coeff_bar_invariant`: when `qⁿ − q⁻ⁿ` is a unit, the solution `c` of
  `c (qⁿ − q⁻ⁿ) = q − q⁻¹` and the solution `c'` of the barred equation
  `c' (q⁻ⁿ − qⁿ) = q⁻¹ − q` are equal.
* `slot_coeff_bar_invariant_any_statistic`: the same for `s^(n+1) c`, any `s` free of `q`.

Over any commutative ring, `q : Rˣ`. No `sorry`, no axiom.
-/

set_option autoImplicit false

namespace QOU.MTower.SlotBarCovariance

open Finset

variable {R : Type*} [CommRing R]

/-- Partial level sum: `(1 − t^{2n}) Σ_{m<M} t^{n(2m+1)} = tⁿ (1 − t^{2nM})`. -/
theorem levels_partial_sum (t : R) (n M : ℕ) :
    (1 - t ^ (2 * n)) * ∑ m ∈ range M, t ^ (n * (2 * m + 1)) = t ^ n * (1 - t ^ (2 * n * M)) := by
  induction M with
  | zero => simp
  | succ M ih =>
    rw [sum_range_succ, mul_add, ih]
    have h1 : t ^ (n * (2 * M + 1)) = t ^ n * t ^ (2 * n * M) := by ring
    have h2 : t ^ (2 * n * (M + 1)) = t ^ (2 * n * M) * t ^ (2 * n) := by ring
    rw [h1, h2]; ring

/-- The level sum gives `c = 1/[n]_q`: from `(1 − q^{-2n}) S = q^{-n}` and `c = h S`,
`c (qⁿ − q⁻ⁿ) = q − q⁻¹`. -/
theorem slot_coeff_eq (q : Rˣ) (n : ℕ) (S c : R)
    (hS : (1 - (↑q⁻¹ : R) ^ (2 * n)) * S = (↑q⁻¹ : R) ^ n)
    (hc : c = ((q : R) - ↑q⁻¹) * S) :
    c * ((q : R) ^ n - (↑q⁻¹ : R) ^ n) = (q : R) - ↑q⁻¹ := by
  have hq : (q : R) * ↑q⁻¹ = 1 := q.mul_inv
  have hqn : (q : R) ^ n * (↑q⁻¹ : R) ^ n = 1 := by rw [← mul_pow, hq, one_pow]
  have key : (q : R) ^ n - (↑q⁻¹ : R) ^ n = (q : R) ^ n * (1 - (↑q⁻¹ : R) ^ (2 * n)) := by
    have : (↑q⁻¹ : R) ^ (2 * n) = (↑q⁻¹ : R) ^ n * (↑q⁻¹ : R) ^ n := by rw [← pow_add]; ring_nf
    rw [this]; linear_combination (↑q⁻¹ : R) ^ n * hqn
  rw [hc, key]
  linear_combination ((q : R) - ↑q⁻¹) * (q : R) ^ n * hS + ((q : R) - ↑q⁻¹) * hqn

/-- Bar invariance of the slot coefficient: the solutions of `c (qⁿ − q⁻ⁿ) = q − q⁻¹` and of its
bar image `c' (q⁻ⁿ − qⁿ) = q⁻¹ − q` coincide when `qⁿ − q⁻ⁿ` is a unit. -/
theorem slot_coeff_bar_invariant (q : Rˣ) (n : ℕ) (c c' : R)
    (hu : IsUnit ((q : R) ^ n - (↑q⁻¹ : R) ^ n))
    (hc : c * ((q : R) ^ n - (↑q⁻¹ : R) ^ n) = (q : R) - ↑q⁻¹)
    (hc' : c' * ((↑q⁻¹ : R) ^ n - (q : R) ^ n) = (↑q⁻¹ : R) - q) :
    c' = c := by
  have h : c' * ((q : R) ^ n - (↑q⁻¹ : R) ^ n) = c * ((q : R) ^ n - (↑q⁻¹ : R) ^ n) := by
    linear_combination -hc' - hc
  exact hu.mul_right_cancel h

/-- Either statistic: the coefficient `s^(n+1) c` (exclusion `s = −1`, bosonic `s = 1`; `s` is free
of `q`) is bar invariant whenever `c` is. So premise `P_f` does not select the statistic. -/
theorem slot_coeff_bar_invariant_any_statistic (q : Rˣ) (n : ℕ) (s c c' : R)
    (hu : IsUnit ((q : R) ^ n - (↑q⁻¹ : R) ^ n))
    (hc : c * ((q : R) ^ n - (↑q⁻¹ : R) ^ n) = (q : R) - ↑q⁻¹)
    (hc' : c' * ((↑q⁻¹ : R) ^ n - (q : R) ^ n) = (↑q⁻¹ : R) - q) :
    s ^ (n + 1) * c' = s ^ (n + 1) * c := by
  rw [slot_coeff_bar_invariant q n c c' hu hc hc']

end QOU.MTower.SlotBarCovariance
