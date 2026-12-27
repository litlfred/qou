/-
Special cases of proof sketches that can be proved now
(bean qou-skf0, audit docs/audits/2026-12-19-conjecture-sketch-narrowing.md).

Each section names the sketch block it narrows. Nothing here proves the
sketch's open step; each result is the reachable special case that the
audit records.
-/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Intervals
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

/-- `c₄` is determined by `c₃` and `c₈` whenever `c₃` is a unit: `c₄ = c₈ · c₃⁻¹`.
Over a field this is `c₄ = c₈ / c₃` for `c₃ ≠ 0`. -/
theorem c4_eq_c8_div_c3 {R : Type*} [CommRing R] (c₃ b : R) (h : IsUnit c₃) :
    c₃ * b ^ 4 = (c₃ ^ 2 * b ^ 4) * Ring.inverse c₃ := by
  rw [show c₃ ^ 2 * b ^ 4 * Ring.inverse c₃ = c₃ * b ^ 4 * (c₃ * Ring.inverse c₃) by ring,
    Ring.mul_inverse_cancel c₃ h, mul_one]

/-- The silver-ratio evaluation at `c₃ = -2`, `b² = 7/8`. -/
theorem silver_values :
    ((-2 : ℚ) * (7 / 8) ^ 2 = -49 / 32) ∧ ((-2 : ℚ) ^ 2 * (7 / 8) ^ 2 = 49 / 16) ∧
    ((-2 : ℚ) * (-49 / 32) = 49 / 16) ∧ ((-2 : ℚ) ^ 2 * (7 / 8) = 7 / 2) ∧
    ((-2 : ℚ) ^ 3 * (7 / 8) = -7) := by
  norm_num

/-! ### Symmetric quantum integers

`qInt q n = q^(n-1) + q^(n-3) + … + q^(1-n)`, for a unit `q` of a commutative
ring, the powers taken in the unit group (ring-first; over a field take `q ≠ 0`). -/

section QInt

variable {R : Type*} [CommRing R]

/-- The symmetric quantum integer `[n]_q`. -/
def qInt (q : Rˣ) (n : ℕ) : R :=
  ∑ i ∈ range n, ((q ^ ((n : ℤ) - 1 - 2 * (i : ℤ)) : Rˣ) : R)

theorem qInt_two (q : Rˣ) : qInt q 2 = q + ((q⁻¹ : Rˣ) : R) := by
  simp [qInt, sum_range_succ]

theorem qInt_three (q : Rˣ) : qInt q 3 = (q : R) ^ 2 + 1 + ((q⁻¹ : Rˣ) : R) ^ 2 := by
  simp [qInt, sum_range_succ]
  try simp only [zpow_ofNat, ← inv_pow, Units.val_pow_eq_pow_val]

theorem qInt_four (q : Rˣ) :
    qInt q 4 = (q : R) ^ 3 + q + ((q⁻¹ : Rˣ) : R) + ((q⁻¹ : Rˣ) : R) ^ 3 := by
  simp [qInt, sum_range_succ]
  try simp only [zpow_ofNat, ← inv_pow, Units.val_pow_eq_pow_val]

/-! ### `prf:hook-weight-derivation-sketch`

The hook formula gives `dim_q [2,2] = [4]_q! / ([3]_q [2]_q² [1]_q) = [4]_q / [2]_q`.
That quotient is the Laurent polynomial `q² + q⁻²`, the q-analogue of
`dim [2,2] = 2`. -/

theorem qInt_four_eq_qInt_two_mul (q : Rˣ) :
    qInt q 4 = qInt q 2 * ((q : R) ^ 2 + ((q⁻¹ : Rˣ) : R) ^ 2) := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := by simp
  rw [qInt_four, qInt_two]
  linear_combination (-((q : R) + ((q⁻¹ : Rˣ) : R))) * hq

/-- `dim_q [2,2] = q² + q⁻²` whenever `[2]_q` is a unit (over a field: `[2]_q ≠ 0`). -/
theorem qdim_22 (q : Rˣ) (h2 : IsUnit (qInt q 2)) :
    qInt q 4 * Ring.inverse (qInt q 2) = (q : R) ^ 2 + ((q⁻¹ : Rˣ) : R) ^ 2 := by
  rw [qInt_four_eq_qInt_two_mul, mul_comm (qInt q 2), mul_assoc, Ring.mul_inverse_cancel _ h2,
    mul_one]

end QInt

/-! ### `prf:q-spectral-sobolev-sketch`

For real `q > 1`, `q^(k-1) ≤ [k]_q ≤ k · q^(k-1)`, so `[k]_q²` grows like
`q^(2k)` up to a polynomial factor. -/

theorem qInt_term_le {q : ℝ} (hq : 1 ≤ q) (k i : ℕ) (_hi : i < k) :
    q ^ ((k : ℤ) - 1 - 2 * (i : ℤ)) ≤ q ^ ((k : ℤ) - 1) :=
  zpow_le_zpow_right₀ hq (by omega)

theorem pow_le_qInt {q : ℝˣ} (hq : 1 ≤ (q : ℝ)) (k : ℕ) (hk : 1 ≤ k) :
    (q : ℝ) ^ ((k : ℤ) - 1) ≤ qInt q k := by
  unfold qInt
  simp only [Units.val_zpow_eq_zpow_val]
  obtain ⟨m, rfl⟩ : ∃ m, k = m + 1 := ⟨k - 1, by omega⟩
  rw [sum_range_succ']
  have h0 : (0 : ℝ) ≤ ∑ i ∈ range m, (q : ℝ) ^ (((m + 1 : ℕ) : ℤ) - 1 - 2 * ((i + 1 : ℕ) : ℤ)) :=
    sum_nonneg fun i _ => zpow_nonneg (by linarith) _
  simp only [Nat.cast_zero, mul_zero, sub_zero]
  linarith

theorem qInt_le {q : ℝˣ} (hq : 1 ≤ (q : ℝ)) (k : ℕ) :
    qInt q k ≤ k * (q : ℝ) ^ ((k : ℤ) - 1) := by
  unfold qInt
  simp only [Units.val_zpow_eq_zpow_val]
  calc ∑ i ∈ range k, (q : ℝ) ^ ((k : ℤ) - 1 - 2 * (i : ℤ))
      ≤ ∑ _i ∈ range k, (q : ℝ) ^ ((k : ℤ) - 1) :=
        sum_le_sum fun i hi => qInt_term_le hq k i (mem_range.mp hi)
    _ = k * (q : ℝ) ^ ((k : ℤ) - 1) := by simp

/-! ### `prf:bar-involution-invariance-sketch` (negative half)

In any algebra over a commutative ring, with `q` a unit, an element `T` with
`T² = (q - q⁻¹) T + 1` is invertible with inverse `T - (q - q⁻¹)`, and when the
structure map is injective that inverse equals `T` only if `q - q⁻¹ = 0`, which
forces `q² = 1`. So the standard bar involution `T ↦ T⁻¹` does not fix `T` when
`q² ≠ 1`; bar-invariance can hold only for special elements. Over a field the
structure map to a nontrivial algebra is injective, so this contains the field
statement. -/

theorem hecke_inv {R A : Type*} [CommRing R] [Ring A] [Algebra R A] (q : Rˣ) (T : A)
    (hT : T * T = algebraMap R A (q - ((q⁻¹ : Rˣ) : R)) * T + 1) :
    T * (T - algebraMap R A (q - ((q⁻¹ : Rˣ) : R))) = 1 ∧
      (T - algebraMap R A (q - ((q⁻¹ : Rˣ) : R))) * T = 1 := by
  constructor
  · rw [mul_sub, hT, Algebra.commutes]; abel
  · rw [sub_mul, hT]; abel

theorem hecke_inv_ne_self {R A : Type*} [CommRing R] [Ring A] [Algebra R A] [FaithfulSMul R A]
    (q : Rˣ) (h : (q : R) ^ 2 ≠ 1) (T : A) :
    T - algebraMap R A (q - ((q⁻¹ : Rˣ) : R)) ≠ T := by
  intro he
  have h0 : algebraMap R A (q - ((q⁻¹ : Rˣ) : R)) = 0 := by
    have := congrArg (fun x => T - x) he; simpa using this
  have : (q : R) - ((q⁻¹ : Rˣ) : R) = 0 :=
    (FaithfulSMul.algebraMap_injective R A).eq_iff.mp (by simpa using h0)
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := by simp
  apply h
  linear_combination (q : R) * this + hq


/-! ### `prf:topological-mass-dilogarithm-sketch` (second equality)

As formal power series over a `ℚ`-algebra (ring-first: the coefficients need `1/n`,
nothing more; a field of characteristic zero is one), with `q` a unit,
`∫₀^z ln_q(1+t)/t dt = -Li₂^q(-z)`, with
`ln_q(1+x) = Σ_{n≥1} (-1)^(n+1) x^n/[n]_q` and
`Li₂^q(z) = Σ_{n≥1} z^n/(n [n]_q)`. Division by `[n]_q` is `Ring.inverse`, which
is `⁻¹` over a field. The formal integral is characterised by
derivative plus zero constant term (`PowerSeries.derivative.ext`), so the
identity is: `X · (ln_q(1+t)/t) = ln_q(1+t)`, and `-Li₂^q(-z)` has derivative
`ln_q(1+t)/t` and constant term `0`. The first equality of the sketch (the
multiplicative integral) is not touched here. -/

section Dilog

open PowerSeries

variable {R : Type*} [CommRing R]

/-- `ln_q(1+x) = Σ_{n≥1} (-1)^(n+1) x^n / [n]_q`. -/
noncomputable def lnqOnePlus (q : Rˣ) : R⟦X⟧ :=
  PowerSeries.mk fun n => if n = 0 then 0 else (-1) ^ (n + 1) * Ring.inverse (qInt q n)

/-- `ln_q(1+t)/t = Σ_{n≥0} (-1)^n t^n / [n+1]_q`. -/
noncomputable def lnqOverT (q : Rˣ) : R⟦X⟧ :=
  PowerSeries.mk fun n => (-1) ^ n * Ring.inverse (qInt q (n + 1))

/-- `-Li₂^q(-z) = Σ_{n≥1} (-1)^(n+1) z^n / (n [n]_q)`. -/
noncomputable def negLi2qNeg (q : Rˣ) : R⟦X⟧ :=
  PowerSeries.mk fun n => if n = 0 then 0 else (-1) ^ (n + 1) * Ring.inverse ((n : R) * qInt q n)

theorem X_mul_lnqOverT (q : Rˣ) : X * lnqOverT q = lnqOnePlus q := by
  ext n
  cases n with
  | zero => simp [lnqOnePlus]
  | succ n =>
    rw [coeff_succ_X_mul]
    simp [lnqOverT, lnqOnePlus, pow_succ]

variable [Algebra ℚ R]

/-- In a `ℚ`-algebra every positive integer is a unit. -/
theorem isUnit_natCast_succ (n : ℕ) : IsUnit ((n : R) + 1) := by
  have h : IsUnit ((n : ℚ) + 1) := IsUnit.mk0 _ (by positivity)
  simpa using h.map (algebraMap ℚ R)

theorem derivative_negLi2qNeg (q : Rˣ) : d⁄dX (negLi2qNeg q) = lnqOverT q := by
  ext n
  rw [coeff_derivative]
  simp only [negLi2qNeg, lnqOverT, coeff_mk, Nat.succ_ne_zero, if_false]
  push_cast
  rw [Ring.mul_inverse_rev, mul_assoc, mul_assoc,
    Ring.inverse_mul_cancel ((n : R) + 1) (isUnit_natCast_succ n), mul_one]
  ring

omit [Algebra ℚ R] in
theorem constantCoeff_negLi2qNeg (q : Rˣ) : constantCoeff (negLi2qNeg q) = 0 := by
  simp [negLi2qNeg, ← coeff_zero_eq_constantCoeff_apply]

/-- A `ℚ`-algebra has no `ℕ`-torsion. -/
theorem noZeroSMulDivisors_nat : NoZeroSMulDivisors ℕ R := by
  refine ⟨fun {n x} h => ?_⟩
  rcases n with _ | n
  · exact Or.inl rfl
  · right
    rw [nsmul_eq_mul] at h
    push_cast at h
    have := congrArg (Ring.inverse ((n : R) + 1) * ·) h
    simpa only [← mul_assoc, Ring.inverse_mul_cancel ((n : R) + 1) (isUnit_natCast_succ n), one_mul,
      mul_zero] using this

/-- Uniqueness of the formal antiderivative: any series with zero constant term
whose derivative is `ln_q(1+t)/t` equals `-Li₂^q(-z)`. -/
theorem eq_negLi2qNeg_of_derivative (q : Rˣ) (F : R⟦X⟧)
    (hD : d⁄dX F = lnqOverT q) (h0 : constantCoeff F = 0) :
    F = negLi2qNeg q :=
  haveI : HasUniqueDiv R := ⟨fun n hn a b h => by
    have hu : IsUnit (n : R) := by
      have : IsUnit (n : ℚ) := IsUnit.mk0 _ (by exact_mod_cast hn)
      simpa using this.map (algebraMap ℚ R)
    simp only [nsmul_eq_mul] at h
    exact hu.mul_left_cancel h⟩
  derivative.ext (by rw [hD, derivative_negLi2qNeg]) (by rw [h0, constantCoeff_negLi2qNeg])

end Dilog

end QOU.MassTheory.SketchSpecialCases
