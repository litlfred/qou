/-
Special cases of proof sketches that can be proved now
(bean qou-skf0, audit docs/audits/2026-12-19-conjecture-sketch-narrowing.md).

Each section names the sketch block it narrows. Nothing here proves the
sketch's open step; each result is the reachable special case that the
audit records.
-/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Abel
import Mathlib.Tactic.LinearCombination
import Mathlib.Data.Real.Basic
import Mathlib.RingTheory.PowerSeries.Derivative

namespace QOU.MassTheory.SketchSpecialCases

open Finset

/-! ### `prf:qbeta-c4-from-c3-c8-product-identity`

Granted the monomial forms `c₄ = c₃ b⁴`, `c₈ = c₃² b⁴`, `c₆ = c₃² b²`,
`c₉ = c₃³ b²`, the product identities hold in any commutative ring.
The closed forms themselves are not derived here. -/

theorem c3_mul_c4_eq_c8 {R : Type*} [CommRing R] (c₃ b : R) :
    c₃ * (c₃ * b ^ 4) = c₃ ^ 2 * b ^ 4 := by ring

theorem c3_mul_c6_eq_c9 {R : Type*} [CommRing R] (c₃ b : R) :
    c₃ * (c₃ ^ 2 * b ^ 2) = c₃ ^ 3 * b ^ 2 := by ring

/-- `c₄` is determined by `c₃` and `c₈` whenever `c₃` is a unit. -/
theorem c4_eq_c8_div_c3 {K : Type*} [Field K] (c₃ b : K) (h : c₃ ≠ 0) :
    c₃ * b ^ 4 = (c₃ ^ 2 * b ^ 4) / c₃ := by
  field_simp

/-- The silver-ratio evaluation at `c₃ = -2`, `b² = 7/8`. -/
theorem silver_values :
    ((-2 : ℚ) * (7 / 8) ^ 2 = -49 / 32) ∧ ((-2 : ℚ) ^ 2 * (7 / 8) ^ 2 = 49 / 16) ∧
    ((-2 : ℚ) * (-49 / 32) = 49 / 16) ∧ ((-2 : ℚ) ^ 2 * (7 / 8) = 7 / 2) ∧
    ((-2 : ℚ) ^ 3 * (7 / 8) = -7) := by
  norm_num

/-! ### Symmetric quantum integers

`qInt q n = q^(n-1) + q^(n-3) + … + q^(1-n)`, written with `zpow` over a
field. -/

/-- The symmetric quantum integer `[n]_q`. -/
noncomputable def qInt {K : Type*} [Field K] (q : K) (n : ℕ) : K :=
  ∑ i ∈ range n, q ^ ((n : ℤ) - 1 - 2 * (i : ℤ))

theorem qInt_two {K : Type*} [Field K] (q : K) : qInt q 2 = q + q⁻¹ := by
  simp [qInt, sum_range_succ]

theorem qInt_three {K : Type*} [Field K] (q : K) : qInt q 3 = q ^ 2 + 1 + (q ^ 2)⁻¹ := by
  simp [qInt, sum_range_succ]
  try norm_cast

theorem qInt_four {K : Type*} [Field K] (q : K) :
    qInt q 4 = q ^ 3 + q + q⁻¹ + (q ^ 3)⁻¹ := by
  simp [qInt, sum_range_succ]
  try norm_cast

/-! ### `prf:hook-weight-derivation-sketch`

The hook formula gives `dim_q [2,2] = [4]_q! / ([3]_q [2]_q² [1]_q) = [4]_q / [2]_q`.
That quotient is the Laurent polynomial `q² + q⁻²`, the q-analogue of
`dim [2,2] = 2`. -/

theorem qInt_four_eq_qInt_two_mul {K : Type*} [Field K] (q : K) (hq : q ≠ 0) :
    qInt q 4 = qInt q 2 * (q ^ 2 + (q ^ 2)⁻¹) := by
  rw [qInt_four, qInt_two]
  field_simp
  ring

/-- `dim_q [2,2] = q² + q⁻²` whenever `[2]_q ≠ 0`. -/
theorem qdim_22 {K : Type*} [Field K] (q : K) (hq : q ≠ 0) (h2 : qInt q 2 ≠ 0) :
    qInt q 4 / qInt q 2 = q ^ 2 + (q ^ 2)⁻¹ := by
  rw [qInt_four_eq_qInt_two_mul q hq]
  field_simp

/-! ### `prf:q-spectral-sobolev-sketch`

For real `q > 1`, `q^(k-1) ≤ [k]_q ≤ k · q^(k-1)`, so `[k]_q²` grows like
`q^(2k)` up to a polynomial factor. -/

theorem qInt_term_le {q : ℝ} (hq : 1 ≤ q) (k i : ℕ) (_hi : i < k) :
    q ^ ((k : ℤ) - 1 - 2 * (i : ℤ)) ≤ q ^ ((k : ℤ) - 1) :=
  zpow_le_zpow_right₀ hq (by omega)

theorem pow_le_qInt {q : ℝ} (hq : 1 ≤ q) (k : ℕ) (hk : 1 ≤ k) :
    q ^ ((k : ℤ) - 1) ≤ qInt q k := by
  unfold qInt
  obtain ⟨m, rfl⟩ : ∃ m, k = m + 1 := ⟨k - 1, by omega⟩
  rw [sum_range_succ']
  have h0 : (0 : ℝ) ≤ ∑ i ∈ range m, q ^ (((m + 1 : ℕ) : ℤ) - 1 - 2 * ((i + 1 : ℕ) : ℤ)) :=
    sum_nonneg fun i _ => zpow_nonneg (by linarith) _
  simp only [Nat.cast_zero, mul_zero, sub_zero]
  linarith

theorem qInt_le {q : ℝ} (hq : 1 ≤ q) (k : ℕ) :
    qInt q k ≤ k * q ^ ((k : ℤ) - 1) := by
  unfold qInt
  calc ∑ i ∈ range k, q ^ ((k : ℤ) - 1 - 2 * (i : ℤ))
      ≤ ∑ _i ∈ range k, q ^ ((k : ℤ) - 1) :=
        sum_le_sum fun i hi => qInt_term_le hq k i (mem_range.mp hi)
    _ = k * q ^ ((k : ℤ) - 1) := by simp

/-! ### `prf:bar-involution-invariance-sketch` (negative half)

In any nontrivial algebra over a field, an element `T` with
`T² = (q - q⁻¹) T + 1` is invertible with inverse `T - (q - q⁻¹)`, and that
inverse equals `T` only if `q - q⁻¹ = 0`. So the standard bar involution
`T ↦ T⁻¹` does not fix `T` when `q² ≠ 1`; bar-invariance can hold only for
special elements. -/

theorem hecke_inv {K A : Type*} [Field K] [Ring A] [Algebra K A] (q : K) (T : A)
    (hT : T * T = algebraMap K A (q - q⁻¹) * T + 1) :
    T * (T - algebraMap K A (q - q⁻¹)) = 1 ∧ (T - algebraMap K A (q - q⁻¹)) * T = 1 := by
  constructor
  · rw [mul_sub, hT, Algebra.commutes]; abel
  · rw [sub_mul, hT]; abel

theorem hecke_inv_ne_self {K A : Type*} [Field K] [Ring A] [Nontrivial A] [Algebra K A]
    (q : K) (hq : q ≠ 0) (h : q ^ 2 ≠ 1) (T : A) :
    T - algebraMap K A (q - q⁻¹) ≠ T := by
  intro he
  have h0 : algebraMap K A (q - q⁻¹) = 0 := by
    have := congrArg (fun x => T - x) he; simpa using this
  have : q - q⁻¹ = 0 := (FaithfulSMul.algebraMap_injective K A).eq_iff.mp (by simpa using h0)
  apply h
  field_simp at this
  linear_combination this


/-! ### `prf:topological-mass-dilogarithm-sketch` (second equality)

As formal power series over a field of characteristic zero,
`∫₀^z ln_q(1+t)/t dt = -Li₂^q(-z)`, with
`ln_q(1+x) = Σ_{n≥1} (-1)^(n+1) x^n/[n]_q` and
`Li₂^q(z) = Σ_{n≥1} z^n/(n [n]_q)`. The formal integral is characterised by
derivative plus zero constant term (`PowerSeries.derivative.ext`), so the
identity is: `X · (ln_q(1+t)/t) = ln_q(1+t)`, and `-Li₂^q(-z)` has derivative
`ln_q(1+t)/t` and constant term `0`. The first equality of the sketch (the
multiplicative integral) is not touched here. -/

section Dilog

open PowerSeries

variable {K : Type*} [Field K] [CharZero K]

/-- `ln_q(1+x) = Σ_{n≥1} (-1)^(n+1) x^n / [n]_q`. -/
noncomputable def lnqOnePlus (q : K) : K⟦X⟧ :=
  PowerSeries.mk fun n => if n = 0 then 0 else (-1) ^ (n + 1) / qInt q n

/-- `ln_q(1+t)/t = Σ_{n≥0} (-1)^n t^n / [n+1]_q`. -/
noncomputable def lnqOverT (q : K) : K⟦X⟧ :=
  PowerSeries.mk fun n => (-1) ^ n / qInt q (n + 1)

/-- `-Li₂^q(-z) = Σ_{n≥1} (-1)^(n+1) z^n / (n [n]_q)`. -/
noncomputable def negLi2qNeg (q : K) : K⟦X⟧ :=
  PowerSeries.mk fun n => if n = 0 then 0 else (-1) ^ (n + 1) / (n * qInt q n)

omit [CharZero K] in
theorem X_mul_lnqOverT (q : K) : X * lnqOverT q = lnqOnePlus q := by
  ext n
  cases n with
  | zero => simp [lnqOnePlus]
  | succ n =>
    rw [coeff_succ_X_mul]
    simp [lnqOverT, lnqOnePlus, pow_succ]

theorem derivative_negLi2qNeg (q : K) : d⁄dX (negLi2qNeg q) = lnqOverT q := by
  ext n
  rw [coeff_derivative]
  simp only [negLi2qNeg, lnqOverT, coeff_mk, Nat.succ_ne_zero, if_false]
  have hn : ((n : K) + 1) ≠ 0 := by exact_mod_cast Nat.succ_ne_zero n
  push_cast
  by_cases hq : qInt q (n + 1) = 0
  · simp [hq]
  · field_simp
    ring

omit [CharZero K] in
theorem constantCoeff_negLi2qNeg (q : K) : constantCoeff (negLi2qNeg q) = 0 := by
  simp [negLi2qNeg, ← coeff_zero_eq_constantCoeff_apply]

/-- Uniqueness of the formal antiderivative: any series with zero constant term
whose derivative is `ln_q(1+t)/t` equals `-Li₂^q(-z)`. -/
theorem eq_negLi2qNeg_of_derivative (q : K) (F : K⟦X⟧)
    (hD : d⁄dX F = lnqOverT q) (h0 : constantCoeff F = 0) :
    F = negLi2qNeg q :=
  derivative.ext (by rw [hD, derivative_negLi2qNeg]) (by rw [h0, constantCoeff_negLi2qNeg])

end Dilog

end QOU.MassTheory.SketchSpecialCases
