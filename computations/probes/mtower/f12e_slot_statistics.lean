/-
F12e: the slot-statistic (S2) and orientation maps on the tower's slot product, finite form.

K_m = q^{-(2m+1)}. Exclusion product E_n(x) = ∏_{m<n} (1 + x K_m); bosonic product
B_n(x) = ∏_{m<n} (1 − x K_m)⁻¹. Proved here (sorry-free):

* `exclusion_mul_bosonic_neg` : E_n(x) · B_n(−x) = 1 — S2 is the fugacity sign flip x ↦ −x
  with f ↦ −f; it is not the inversion x ↦ 1/x.
* `exclusion_qshift`          : E_{n+1}(q² x) = (1 + q x) · E_n(x) — the first-order (rank-1)
  q-difference equation; by Ramis–Sauloy–Zhang (arXiv:0903.0853, dim 𝓕 = Σ_{i<j} rᵢrⱼ(μⱼ−μᵢ))
  a rank-1 module has no analytic Stokes moduli (cited, not formalised).
* `exclusion_pos`             : 0 ≤ x, 0 < q ⟹ 0 < E_n(x) — exclusion is positive on the
  whole fugacity half-line.
* `bosonic_factor_neg`        : 1 < q, q < x ⟹ 1 − x K_0 < 0 — the bosonic product changes sign
  past its first pole x = q, so ln B is not real there.

The infinite statements (Jacobi triple product E(x)E(1/x) = θ(x)/(p;p)_∞, which is what makes
the orientation x ↦ 1/x equal to f ↦ −f modulo the theta term) are checked numerically in
f12e_stokes_orientation_probe.py and cited, not formalised.
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.LinearCombination

namespace F12e

open Finset

/-- `K_m = q^{-(2m+1)}`. -/
noncomputable def Kk {R : Type*} [Field R] (q : R) (m : ℕ) : R := (q ^ (2 * m + 1))⁻¹

noncomputable def excl {R : Type*} [Field R] (q x : R) (n : ℕ) : R :=
  ∏ m ∈ range n, (1 + x * Kk q m)

noncomputable def bos {R : Type*} [Field R] (q x : R) (n : ℕ) : R :=
  ∏ m ∈ range n, (1 - x * Kk q m)⁻¹

theorem exclusion_mul_bosonic_neg {R : Type*} [Field R] (q x : R) (n : ℕ)
    (h : ∀ m < n, 1 + x * Kk q m ≠ 0) : excl q x n * bos q (-x) n = 1 := by
  unfold excl bos
  rw [← prod_mul_distrib]
  apply prod_eq_one
  intro m hm
  have := h m (mem_range.mp hm)
  rw [neg_mul, sub_neg_eq_add, mul_inv_cancel₀ this]

theorem exclusion_qshift {R : Type*} [Field R] (q x : R) (hq : q ≠ 0) (n : ℕ) :
    excl q (q ^ 2 * x) (n + 1) = (1 + q * x) * excl q x n := by
  unfold excl
  rw [prod_range_succ']
  have h0 : q ^ 2 * x * Kk q 0 = q * x := by
    unfold Kk
    rw [show 2 * 0 + 1 = 1 by rfl, pow_one, sq]
    field_simp
  have hs : ∀ m, q ^ 2 * x * Kk q (m + 1) = x * Kk q m := by
    intro m
    unfold Kk
    rw [show 2 * (m + 1) + 1 = (2 * m + 1) + 2 by ring, pow_add]
    have : q ^ (2 * m + 1) ≠ 0 := pow_ne_zero _ hq
    field_simp
  simp only [hs, h0]
  ring

theorem exclusion_pos (q x : ℝ) (hq : 0 < q) (hx : 0 ≤ x) (n : ℕ) : 0 < excl q x n := by
  unfold excl
  apply prod_pos
  intro m _
  have : 0 < Kk q m := by unfold Kk; positivity
  nlinarith [mul_nonneg hx this.le]

theorem bosonic_factor_neg (q x : ℝ) (hq : 1 < q) (hx : q < x) : 1 - x * Kk q 0 < 0 := by
  unfold Kk
  have hq0 : 0 < q := by linarith
  rw [show 2 * 0 + 1 = 1 by rfl, pow_one, sub_neg, ← div_eq_mul_inv, one_lt_div hq0]
  exact hx

/-- Truncated theta difference: for x > 0 and nonnegative coefficients c (c_n = p^{n²/2}),
Σ c_n (x^{n+1} + x^{−(n+1)} − 2) ≥ 0. This is θ_N(x) − θ_N(1) ≥ 0 for the symmetric truncation.
So the Gaussian term ΔΘ in "S in the other orientation = D + ΔΘ" is ≥ 0, and vanishes only at
x = 1. -/
theorem theta_diff_nonneg (x : ℝ) (hx : 0 < x) (c : ℕ → ℝ) (hc : ∀ n, 0 ≤ c n) (N : ℕ) :
    0 ≤ ∑ n ∈ range N, c n * (x ^ (n + 1) + (x ^ (n + 1))⁻¹ - 2) := by
  apply sum_nonneg
  intro n _
  have ha : 0 < x ^ (n + 1) := pow_pos hx _
  have key : 0 ≤ x ^ (n + 1) + (x ^ (n + 1))⁻¹ - 2 := by
    have : x ^ (n + 1) + (x ^ (n + 1))⁻¹ - 2 = (x ^ (n + 1) - 1) ^ 2 / x ^ (n + 1) := by
      field_simp; ring
    rw [this]; positivity
  exact mul_nonneg (hc n) key

end F12e
