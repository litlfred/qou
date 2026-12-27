/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.Ring.GeomSum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

/-!
# Spectral dimension of the vacuum algebra's q-Laplacian: polylogarithmic at `q > 1`, four at `q = 1`

The covariant `q`-Laplacian on the quantum plane `Vac(V)` is the cleared `U_q(sl₂)` Casimir
(`QOU.QuantumGroup.CovariantQLaplacian.casimir_irrep`, `QuantumPlaneCovariant.casimir_on_degree`):
on the degree-`m` component, of rank `m + 1`, it acts by `q^{m+1} + q^{-(m+1)}`. Its eigenvalue
above the vacuum is

  `E_m = q^{m+1} + q^{-(m+1)} − q − q^{-1}`.

On `Vac(V) ⊗ Vac(V̄)` the Laplacian is the sum of the two Casimirs, with eigenvalue `E_m + E_n` and
multiplicity `(m + 1)(n + 1)`; its graded ranks `C(k+3, 3)` give growth dimension four
(`MathlibExt.SlotFockTrace.conv_succ_eq_choose`).

This file proves, over every strictly ordered commutative ring:

* `eigen_factor`: `E_m = (q − 1)² q^{-(m+1)} [m]_q [m+2]_q` with `[n]_q = Σ_{i<n} q^i`. At `q = 1`
  this is `m (m + 2)`, the classical Casimir: quadratic in the degree.
* `eigen_ge`: for `q ≥ 1`, `E_m ≥ q^m − 2`. So for `q > 1` the eigenvalues grow geometrically in
  the degree.
* `modes_below`: for `q > 1`, `E_m + E_n ≤ q^K − 2` forces `m ≤ K` and `n ≤ K`. The modes below an
  eigenvalue `Λ` therefore number at most `C(K+2, 2)²` with `K ≈ log_q Λ`: polynomial in
  `log Λ`, so the Weyl exponent, and the heat-trace dimension, is `0` at every fixed `q > 1`.
* `classical_modes_below`: at `q = 1`, all `C(M+2, 2)²` modes with `m, n ≤ M` lie below
  `2 M (M + 2)`: the count grows like `Λ²`, dimension four.

So the growth dimension four is the heat-trace dimension only at `q = 1`. At fixed `q > 1` it
appears only in the window between the two regimes (the quadratic approximation of
`eigen_factor` holds for `m log q ≪ 1`), and the strict small-`t` heat-trace dimension is `0`.
-/

set_option autoImplicit false

namespace QOU.QuantumGroup.VacuumHeatSpectralDimension

variable {R : Type*} [CommRing R]

/-- Eigenvalue of the cleared Casimir on degree `m`, above the vacuum. -/
def eig (q qi : R) (m : ℕ) : R := q ^ (m + 1) + qi ^ (m + 1) - q - qi

/-- `q`-integer `[n]_q = Σ_{i<n} q^i`. -/
def qint (q : R) (n : ℕ) : R := ∑ i ∈ Finset.range n, q ^ i

theorem pow_sub_one_eq (q : R) (n : ℕ) : q ^ n - 1 = (q - 1) * qint q n := by
  unfold qint; rw [mul_comm, geom_sum_mul]

/-- Normalised eigenvalue `q^{-(m+1)} [m]_q [m+2]_q`; `E_m = (q − 1)²` times it. -/
def eigN (q qi : R) (m : ℕ) : R := qi ^ (m + 1) * qint q m * qint q (m + 2)

/-- `E_m = (q − 1)² q^{-(m+1)} [m]_q [m+2]_q`. -/
theorem eigen_factor {q qi : R} (hqi : q * qi = 1) (m : ℕ) :
    eig q qi m = (q - 1) ^ 2 * eigN q qi m := by
  have hp : q ^ (m + 1) * qi ^ (m + 1) = 1 := by rw [← mul_pow, hqi, one_pow]
  have hm : q ^ m * qi ^ m = 1 := by rw [← mul_pow, hqi, one_pow]
  have key : eig q qi m = qi ^ (m + 1) * ((q ^ m - 1) * (q ^ (m + 2) - 1)) := by
    unfold eig
    linear_combination (q - q ^ (m + 1)) * hp + qi * hm
  rw [key, pow_sub_one_eq q m, pow_sub_one_eq q (m + 2)]
  unfold eigN; ring

theorem qint_one (n : ℕ) : qint (1 : R) n = n := by
  simp [qint]

/-- At `q = 1` the normalised eigenvalue is the classical Casimir `m (m + 2)`. -/
theorem eigN_one (m : ℕ) : eigN (1 : R) 1 m = (m * (m + 2) : ℕ) := by
  unfold eigN; rw [qint_one, qint_one]; push_cast; ring

section Ordered

variable [LinearOrder R] [IsStrictOrderedRing R]

theorem qi_pos {q qi : R} (hqi : q * qi = 1) (hq : 1 ≤ q) : 0 < qi := by
  by_contra h
  push_neg at h
  nlinarith

theorem qi_le_one {q qi : R} (hqi : q * qi = 1) (hq : 1 ≤ q) : qi ≤ 1 := by
  have := qi_pos hqi hq
  nlinarith

/-- For `q ≥ 1` the eigenvalue is nonnegative. -/
theorem eig_nonneg {q qi : R} (hqi : q * qi = 1) (hq : 1 ≤ q) (m : ℕ) : 0 ≤ eig q qi m := by
  have hp : q ^ (m + 1) * qi ^ (m + 1) = 1 := by rw [← mul_pow, hqi, one_pow]
  have hm : q ^ m * qi ^ m = 1 := by rw [← mul_pow, hqi, one_pow]
  have key : eig q qi m = qi ^ (m + 1) * ((q ^ m - 1) * (q ^ (m + 2) - 1)) := by
    unfold eig
    linear_combination (q - q ^ (m + 1)) * hp + qi * hm
  rw [key]
  have h0 := (qi_pos hqi hq).le
  have a : 0 ≤ q ^ m - 1 := sub_nonneg.mpr (one_le_pow₀ hq)
  have b : 0 ≤ q ^ (m + 2) - 1 := sub_nonneg.mpr (one_le_pow₀ hq)
  positivity

/-- For `q ≥ 1`, `E_m ≥ q^m − 2`: geometric growth in the degree once `q > 1`. -/
theorem eigen_ge {q qi : R} (hqi : q * qi = 1) (hq : 1 ≤ q) (m : ℕ) :
    q ^ m - 2 ≤ eig q qi m := by
  have h0 := (qi_pos hqi hq)
  have h1 := qi_le_one hqi hq
  have a : 0 ≤ (q - 1) * (q ^ m - 1) :=
    mul_nonneg (sub_nonneg.mpr hq) (sub_nonneg.mpr (one_le_pow₀ hq))
  have c : 0 ≤ qi ^ (m + 1) := (pow_pos h0 _).le
  unfold eig
  nlinarith [pow_succ q m]

/-- For `q > 1`, a mode pair `(m, n)` of `Vac(V) ⊗ Vac(V̄)` with eigenvalue at most `q^K − 2` has
`m ≤ K` and `n ≤ K`. So at most `C(K+2, 2)²` modes lie below `Λ = q^K − 2`: polynomial in
`log Λ`, heat-trace dimension `0`. -/
theorem modes_below {q qi : R} (hqi : q * qi = 1) (hq : 1 < q) {m n K : ℕ}
    (h : eig q qi m + eig q qi n ≤ q ^ K - 2) : m ≤ K ∧ n ≤ K := by
  have em := eigen_ge hqi hq.le m
  have en := eigen_ge hqi hq.le n
  have pm := eig_nonneg hqi hq.le m
  have pn := eig_nonneg hqi hq.le n
  constructor
  · exact (pow_le_pow_iff_right₀ hq).mp (by linarith)
  · exact (pow_le_pow_iff_right₀ hq).mp (by linarith)

end Ordered

/-- Multiplicities: `2 Σ_{m ≤ K} (m + 1) = (K + 1)(K + 2)`. -/
theorem two_mul_sum_mult (K : ℕ) :
    2 * ∑ m ∈ Finset.range (K + 1), (m + 1) = (K + 1) * (K + 2) := by
  induction K with
  | zero => simp
  | succ K ih => rw [Finset.sum_range_succ, mul_add, ih]; ring

/-- At `q = 1` (normalised eigenvalue `m (m + 2)`), every mode pair with `m, n ≤ M` lies below
`2 M (M + 2)`: at least `C(M+2, 2)²` modes below `Λ ≈ 2 M²`, so the count grows like `Λ²`,
dimension four. -/
theorem classical_modes_below {m n M : ℕ} (hm : m ≤ M) (hn : n ≤ M) :
    m * (m + 2) + n * (n + 2) ≤ 2 * (M * (M + 2)) := by
  have a := Nat.mul_le_mul hm (Nat.add_le_add_right hm 2)
  have b := Nat.mul_le_mul hn (Nat.add_le_add_right hn 2)
  omega

end QOU.QuantumGroup.VacuumHeatSpectralDimension
