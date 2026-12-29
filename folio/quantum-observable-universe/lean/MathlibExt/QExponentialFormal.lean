/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Algebra.Field.GeomSum
import Mathlib.Algebra.Order.Ring.GeomSum
import Mathlib.Algebra.Order.Field.GeomSum
import Mathlib.RingTheory.PowerSeries.Derivative
import Mathlib.RingTheory.PowerSeries.WellKnown
import Mathlib.Tactic.LinearCombination

/-!
# The formal `q`-exponential over a commutative ring

`[n]_q = 1 + q + ⋯ + q^{n-1}`, `[n]_q! = [1]_q ⋯ [n]_q` and `(q; q)_n = (1 - q) ⋯ (1 - qⁿ)`, over any
commutative ring. When every `1 - q^{n+1}` is a unit, let `C = ∑ xⁿ / (q; q)_n`. The equation
`(1 - x) C(x) = C(q x)` gives

* `cSer_mul_dSer` : `1 / C = ∑ (-1)ⁿ q^{n(n-1)/2} xⁿ / (q; q)_n`;
* `log_deriv`, `nat_mul_inv_poch` : `x C' / C = ∑_{n ≥ 1} xⁿ / (1 - qⁿ)`.
-/

set_option autoImplicit false

open Finset PowerSeries

namespace MathlibExt.QExponential

section Algebra

variable {K : Type*} [CommRing K]

/-- `[n]_q = 1 + q + ⋯ + q^{n-1}`. -/
def bracket (q : K) (n : ℕ) : K := ∑ k ∈ range n, q ^ k

/-- `[n]_q! = [1]_q ⋯ [n]_q`. -/
def factorial (q : K) (n : ℕ) : K := ∏ k ∈ range n, bracket q (k + 1)

/-- `(q; q)_n = (1 - q) ⋯ (1 - qⁿ)`. -/
def poch (q : K) (n : ℕ) : K := ∏ k ∈ range n, (1 - q ^ (k + 1))

theorem one_sub_mul_bracket (q : K) (n : ℕ) : (1 - q) * bracket q n = 1 - q ^ n :=
  mul_neg_geom_sum q n

theorem factorial_succ (q : K) (n : ℕ) : factorial q (n + 1) = factorial q n * bracket q (n + 1) :=
  prod_range_succ _ _

theorem poch_succ (q : K) (n : ℕ) : poch q (n + 1) = poch q n * (1 - q ^ (n + 1)) :=
  prod_range_succ _ _

/-- `(1 - q)ⁿ [n]_q! = (q; q)_n`. -/
theorem one_sub_pow_mul_factorial (q : K) (n : ℕ) : (1 - q) ^ n * factorial q n = poch q n := by
  rw [factorial, poch, ← prod_congr rfl fun k _ => one_sub_mul_bracket q (k + 1), prod_mul_distrib,
    prod_const, card_range]

theorem tri_succ (n : ℕ) : (n + 1) * (n + 1 - 1) / 2 = n * (n - 1) / 2 + n := by
  rw [← Nat.choose_two_right, ← Nat.choose_two_right, Nat.choose_succ_succ' n 1, Nat.choose_one_right,
    add_comm]

theorem bracket_inversion {q p : K} (h : q * p = 1) (n : ℕ) :
    bracket q (n + 1) = q ^ n * bracket p (n + 1) := by
  rw [bracket, bracket, ← sum_range_reflect, mul_sum]
  refine sum_congr rfl fun k hk => ?_
  have hk' : k ≤ n := Nat.lt_succ_iff.mp (mem_range.mp hk)
  rw [show n + 1 - 1 - k = n - k by omega]
  conv_rhs => rw [← Nat.sub_add_cancel hk', pow_add, mul_assoc, ← mul_pow, h, one_pow, mul_one]

/-- `[n]_q! = q^{n(n-1)/2} [n]_{1/q}!`, over any commutative ring. -/
theorem factorial_inversion {q p : K} (h : q * p = 1) (n : ℕ) :
    factorial q n = q ^ (n * (n - 1) / 2) * factorial p n := by
  induction n with
  | zero => simp [factorial]
  | succ n ih =>
    rw [factorial_succ, factorial_succ, ih, bracket_inversion h, tri_succ, pow_add]
    ring

theorem factorial_one (n : ℕ) : factorial (1 : K) n = n.factorial := by
  induction n with
  | zero => simp [factorial]
  | succ n ih => rw [factorial_succ, ih, bracket, Nat.factorial_succ]; simp; ring

theorem factorial_ne_zero [IsDomain K] {q : K} (h : ∀ n, q ^ (n + 1) ≠ 1) (n : ℕ) :
    factorial q n ≠ 0 := by
  refine prod_ne_zero_iff.mpr fun k _ hk => h k ?_
  have := one_sub_mul_bracket q (k + 1)
  rw [hk, mul_zero] at this
  exact (sub_eq_zero.mp this.symm).symm

end Algebra

section Formal

variable {K : Type*} [CommRing K] (q : K)

/-- `C = ∑ xⁿ / (q; q)_n`. -/
noncomputable def cSer : K⟦X⟧ := PowerSeries.mk fun n => Ring.inverse (poch q n)

/-- `D = ∑ (-1)ⁿ q^{n(n-1)/2} xⁿ / (q; q)_n`. -/
noncomputable def dSer : K⟦X⟧ :=
  PowerSeries.mk fun n => (-1) ^ n * q ^ (n * (n - 1) / 2) * Ring.inverse (poch q n)

variable {q} (hq : ∀ n, IsUnit (1 - q ^ (n + 1)))

include hq

theorem isUnit_poch (n : ℕ) : IsUnit (poch q n) := by
  induction n with
  | zero => simp [poch]
  | succ n ih => rw [poch_succ]; exact ih.mul (hq n)

theorem inv_poch_succ (n : ℕ) : (1 - q ^ (n + 1)) * Ring.inverse (poch q (n + 1)) = Ring.inverse (poch q n) := by
  rw [poch_succ, Ring.mul_inverse_rev, ← mul_assoc, Ring.mul_inverse_cancel _ (hq n), one_mul]

theorem cSer_eq : (1 - X) * cSer q = rescale q (cSer q) := by
  ext n
  rw [sub_mul, one_mul, map_sub, coeff_rescale]
  cases n with
  | zero => simp
  | succ n =>
    rw [coeff_succ_X_mul, cSer, coeff_mk, coeff_mk, ← inv_poch_succ hq n]
    ring

theorem dSer_eq : dSer q = (1 - X) * rescale q (dSer q) := by
  ext n
  rw [sub_mul, one_mul, map_sub, coeff_rescale]
  cases n with
  | zero => simp
  | succ n =>
    rw [coeff_succ_X_mul, coeff_rescale, dSer, coeff_mk, coeff_mk, ← inv_poch_succ hq n,
      tri_succ n, pow_succ (-1 : K), pow_add q (n * (n - 1) / 2)]
    ring

/-- A series fixed by `x ↦ q x` is constant. -/
theorem coeff_eq_zero_of_rescale {F : K⟦X⟧} (hF : rescale q F = F) (n : ℕ) :
    PowerSeries.coeff (n + 1) F = 0 := by
  have h := congrArg (PowerSeries.coeff (n + 1)) hF
  rw [coeff_rescale] at h
  have h1 : (q ^ (n + 1) - 1) * PowerSeries.coeff (n + 1) F = 0 := by rw [sub_mul, h]; ring
  refine (hq n).mul_right_eq_zero.1 ?_
  linear_combination -h1

theorem cSer_mul_dSer : cSer q * dSer q = 1 := by
  have h : rescale q (cSer q * dSer q) = cSer q * dSer q := by
    rw [map_mul, ← cSer_eq hq]
    conv_rhs => rw [dSer_eq hq]
    ring
  ext n
  cases n with
  | zero => simp [cSer, dSer, poch]
  | succ n => rw [coeff_eq_zero_of_rescale hq h n, coeff_one, if_neg n.succ_ne_zero]

/-- `x C' · D = ∑_{n ≥ 1} xⁿ / (1 - qⁿ)`. -/
theorem log_deriv (n : ℕ) :
    PowerSeries.coeff n (PowerSeries.mk (fun n => (n : K) * Ring.inverse (poch q n)) * dSer q) = Ring.inverse (1 - q ^ n) := by
  set T : K⟦X⟧ := PowerSeries.mk fun n => (n : K) * Ring.inverse (poch q n) with hT
  have h1 : rescale q T = (1 - X) * T - X * cSer q := by
    ext n
    rw [coeff_rescale, sub_mul, one_mul, map_sub, map_sub]
    cases n with
    | zero => simp [hT]
    | succ n =>
      rw [coeff_succ_X_mul, coeff_succ_X_mul, hT, cSer, coeff_mk, coeff_mk, coeff_mk, ← inv_poch_succ hq n]
      push_cast
      ring
  have h2 : (1 - X) * (T * dSer q - rescale q (T * dSer q)) = X := by
    have h3 : (1 - X) * rescale q (T * dSer q) = ((1 - X) * T - X * cSer q) * dSer q := by
      rw [map_mul, h1]
      conv_rhs => rw [dSer_eq hq]
      ring
    rw [mul_sub, h3]
    linear_combination X * cSer_mul_dSer hq
  have h3 : T * dSer q - rescale q (T * dSer q) = X * PowerSeries.mk fun _ => (1 : K) := by
    have h4 : (1 - X : K⟦X⟧) * PowerSeries.mk (fun _ => (1 : K)) = 1 := by
      rw [mul_comm]; exact PowerSeries.mk_one_mul_one_sub_eq_one K
    calc _ = ((1 - X : K⟦X⟧) * PowerSeries.mk (fun _ => (1 : K))) * (T * dSer q - rescale q (T * dSer q)) := by
            rw [h4, one_mul]
      _ = PowerSeries.mk (fun _ => (1 : K)) * ((1 - X) * (T * dSer q - rescale q (T * dSer q))) := by ring
      _ = _ := by rw [h2, mul_comm]
  cases n with
  | zero => simp [hT]
  | succ n =>
    have h4 := congrArg (PowerSeries.coeff (n + 1)) h3
    rw [map_sub, coeff_rescale, coeff_succ_X_mul, coeff_mk] at h4
    rw [← sub_eq_zero]
    refine (hq n).mul_right_eq_zero.1 ?_
    rw [mul_sub, Ring.mul_inverse_cancel _ (hq n)]
    linear_combination h4

/-- `n / (q; q)_n = ∑_{k + j = n} 1 / (1 - q^k) · 1 / (q; q)_j`, the term `k = 0` being zero. -/
theorem nat_mul_inv_poch (n : ℕ) :
    (n : K) * Ring.inverse (poch q n) = ∑ p ∈ antidiagonal n, Ring.inverse (1 - q ^ p.1) * Ring.inverse (poch q p.2) := by
  have h : PowerSeries.mk (fun n => (n : K) * Ring.inverse (poch q n))
      = PowerSeries.mk (fun n => Ring.inverse (1 - q ^ n)) * cSer q := by
    have h1 : PowerSeries.mk (fun n => (n : K) * Ring.inverse (poch q n)) * dSer q
        = PowerSeries.mk (fun n => Ring.inverse (1 - q ^ n)) := by
      ext n
      rw [log_deriv hq, coeff_mk]
    rw [← h1, mul_assoc, mul_comm (dSer q), cSer_mul_dSer hq, mul_one]
  have h2 := congrArg (PowerSeries.coeff n) h
  rw [coeff_mk, coeff_mul] at h2
  simpa only [coeff_mk, cSer] using h2

end Formal

end MathlibExt.QExponential
