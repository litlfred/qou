import Mathlib.RingTheory.PowerSeries.Derivative
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Ring.GeomSum

/-!
# The symmetric series of a strand, and where the dilogarithm comes from

A strand whose letters carry the weights `w i` has the exterior series `∏ (1 - w i X)` (signed) and the
symmetric series `S`, its inverse. Nothing here uses a limit, a field or a fraction.

* `theta_symmetric`: `X S' = S · ∑ₘ pₘ Xᵐ`, where `pₘ = ∑ (w i)ᵐ` is the size of the `m`-th power of the
  strand. For the weights `1, q, …, q^(k-1)` one has `pₘ (1 - qᵐ) = 1 - q^(k m)` (`powerSum_geometric`).
* `theta_limit`: when the degree grows, the symmetric series becomes the series `S` with
  `(1 - X) S(X) = S(q X)`, and `X S' = S · L` with `Lₘ (1 - qᵐ) = 1`.
* `theta_dilog`: so `(1 - q) X S' = S · T` with `Tₘ (1 + q + … + q^(m-1)) = 1`. The series `T` is
  defined at `q = 1` too, where `Tₘ m = 1`: it is `X` times the derivative of the dilogarithm
  `∑ Xᵐ / m²` (`theta_dilog_at_one`).

*Why.* A strand of fixed degree has finitely many weights, so its power sums are finite sums. With all
weights `1, q, q², …` the power sum is the geometric series `1 / (1 - qᵐ)`. This is the only new
denominator, and it turns the `1/m` of the logarithm into the `1/m²` of the dilogarithm.
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.StrandSeries

open PowerSeries Finset

variable {R : Type*} [CommRing R] {ι : Type*}

/-- The signed exterior series of a strand with the weights `w i`. -/
noncomputable def exterior (s : Finset ι) (w : ι → R) : R⟦X⟧ := ∏ i ∈ s, (1 - C (w i) * X)

/-- The series of the power sums, without a constant term. -/
noncomputable def powerSums (s : Finset ι) (w : ι → R) : R⟦X⟧ :=
  mk fun m => if m = 0 then 0 else ∑ i ∈ s, w i ^ m

theorem one_sub_mul_powers (a : R) :
    (1 - C a * X) * (mk fun m => if m = 0 then 0 else a ^ m) = (C a * X : R⟦X⟧) := by
  ext n
  rw [sub_mul, one_mul, map_sub, mul_assoc, coeff_C_mul, coeff_C_mul]
  rcases n with _ | _ | n
  · simp
  · simp [coeff_succ_X_mul, coeff_X]
  · simp [coeff_succ_X_mul, coeff_X, pow_succ]; ring

theorem theta_exterior (s : Finset ι) (w : ι → R) :
    X * d⁄dX (exterior s w) = -(exterior s w * powerSums s w) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    have : powerSums (∅ : Finset ι) w = 0 := by ext m; simp [powerSums]
    simp [exterior, this]
  | insert a s ha ih =>
    have hp : powerSums (insert a s) w =
        (mk fun m => if m = 0 then 0 else w a ^ m) + powerSums s w := by
      ext m
      by_cases hm : m = 0 <;> simp [powerSums, hm, sum_insert ha]
    have he : exterior (insert a s) w = (1 - C (w a) * X) * exterior s w := by
      simp [exterior, prod_insert ha]
    have hd : d⁄dX (1 - C (w a) * X : R⟦X⟧) = -C (w a) := by
      simp [Derivation.leibniz, derivative_C, derivative_X]
    rw [he, hp, Derivation.leibniz, hd]
    simp only [smul_eq_mul]
    linear_combination (1 - C (w a) * X) * ih + exterior s w * one_sub_mul_powers (w a)

/-- **The logarithmic derivative of the symmetric series is the series of the power sums.** -/
theorem theta_symmetric (s : Finset ι) (w : ι → R) (S : R⟦X⟧) (hS : S * exterior s w = 1) :
    X * d⁄dX S = S * powerSums s w := by
  have h := congrArg (derivative (R := R)) hS
  rw [Derivation.leibniz] at h
  simp only [smul_eq_mul, derivative_one] at h
  linear_combination (X * S) * h - S ^ 2 * theta_exterior s w
    + (S * powerSums s w - X * d⁄dX S) * hS

/-- For the weights `1, q, …, q^(k-1)` the power sum is a finite geometric sum. -/
theorem powerSum_geometric (q : R) (k m : ℕ) :
    (∑ i ∈ range k, (q ^ i) ^ m) * (1 - q ^ m) = 1 - q ^ (k * m) := by
  have h := geom_sum_mul_neg (q ^ m) k
  rw [← pow_mul, mul_comm m k] at h
  rw [← h]
  congr 1
  exact sum_congr rfl fun i _ => by rw [← pow_mul, ← pow_mul, mul_comm]

/-! ### The degree grows -/

/-- A series fixed by `(1 - X) F(X) = F(q X)` and without a constant term is zero. -/
theorem eq_zero_of_step {q : R} (hq : ∀ m : ℕ, IsUnit (1 - q ^ (m + 1))) {F : R⟦X⟧}
    (h : (1 - X) * F = rescale q F) (h0 : coeff 0 F = 0) : F = 0 := by
  ext n
  induction n with
  | zero => simpa using h0
  | succ n ih =>
    have e := congrArg (coeff (n + 1)) h
    rw [sub_mul, one_mul, map_sub, coeff_succ_X_mul, coeff_rescale, ih] at e
    refine (hq n).mul_left_cancel ?_
    simp only [map_zero] at e ⊢
    linear_combination e

/-- `X` times the derivative commutes with `X ↦ q X`. -/
theorem theta_rescale (q : R) (F : R⟦X⟧) :
    rescale q (X * d⁄dX F) = X * d⁄dX (rescale q F) := by
  ext n
  rcases n with _ | n
  · simp
  · simp only [coeff_rescale, coeff_succ_X_mul, coeff_derivative]; ring

/-- **The symmetric series of a strand of growing degree.** -/
theorem theta_limit {q : R} (hq : ∀ m : ℕ, IsUnit (1 - q ^ (m + 1))) {S L : R⟦X⟧}
    (hS : (1 - X) * S = rescale q S) (hL0 : coeff 0 L = 0)
    (hL : ∀ m : ℕ, coeff (m + 1) L * (1 - q ^ (m + 1)) = 1) :
    X * d⁄dX S = S * L := by
  have hc : constantCoeff L = 0 := by simpa using hL0
  have hr : constantCoeff (rescale q L) = 0 := by
    rw [← coeff_zero_eq_constantCoeff_apply, coeff_rescale, hL0, mul_zero]
  have hLs : (1 - X) * (L - rescale q L) = (X : R⟦X⟧) := by
    ext n
    rw [sub_mul, one_mul, map_sub]
    rcases n with _ | _ | n
    · simp [hc, hr]
    · have := hL 0
      simp only [map_sub, coeff_succ_X_mul, coeff_rescale, coeff_X, hL0, zero_add, ite_true]
      linear_combination this
    · have h1 := hL n
      have h2 := hL (n + 1)
      simp only [map_sub, coeff_succ_X_mul, coeff_rescale, coeff_X]
      rw [ite_eq_right (by omega)]
      linear_combination h2 - h1
  have hd : rescale q (X * d⁄dX S) = (1 - X) * (X * d⁄dX S) - X * S := by
    rw [theta_rescale, ← hS, Derivation.leibniz]
    simp only [smul_eq_mul, map_sub, derivative_one, derivative_X]
    ring
  refine sub_eq_zero.1 (eq_zero_of_step hq ?_ (by simp [hc]))
  rw [map_sub, hd, map_mul, ← hS]
  linear_combination (-S) * hLs

/-- **The dilogarithm.** After multiplication by `1 - q` the only denominators left are the quantum
integers `1 + q + … + q^(m-1)`. -/
theorem theta_dilog {q : R} (hq : ∀ m : ℕ, IsUnit (1 - q ^ (m + 1))) {S T : R⟦X⟧}
    (hS : (1 - X) * S = rescale q S) (hT0 : coeff 0 T = 0)
    (hT : ∀ m : ℕ, coeff (m + 1) T * ∑ i ∈ range (m + 1), q ^ i = 1) :
    C (1 - q) * (X * d⁄dX S) = S * T := by
  obtain ⟨u, hu⟩ := by simpa using hq 0
  have h := theta_limit hq (S := S) (L := C (↑u⁻¹ : R) * T) hS (by simp [hT0]) fun m => by
    have g := geom_sum_mul_neg q (m + 1)
    have hi : (↑u⁻¹ : R) * u = 1 := u.inv_mul
    rw [coeff_C_mul, ← g, ← hu]
    linear_combination (↑u⁻¹ * u : R) * hT m + hi
  have hc : (C (1 - q) * C (↑u⁻¹ : R) : R⟦X⟧) = 1 := by
    rw [← map_mul, ← hu, u.mul_inv, map_one]
  rw [h]
  linear_combination (S * T) * hc

/-- At `q = 1` the series `T` is `X` times the derivative of the dilogarithm `D = ∑ Xᵐ / m²`. -/
theorem theta_dilog_at_one {T D : R⟦X⟧} (hT0 : coeff 0 T = 0)
    (hT : ∀ m : ℕ, coeff (m + 1) T * ∑ i ∈ range (m + 1), (1 : R) ^ i = 1)
    (hD : ∀ m : ℕ, coeff (m + 1) D * ((m + 1 : ℕ) : R) ^ 2 = 1) :
    X * d⁄dX D = T := by
  ext n
  rcases n with _ | n
  · simp [hT0]
  · have h1 := hT n
    have h2 := hD n
    simp only [one_pow, sum_const, card_range, nsmul_eq_mul, mul_one] at h1
    rw [coeff_succ_X_mul, coeff_derivative]
    push_cast at h1 h2 ⊢
    linear_combination coeff (n + 1) T * h2 - (coeff (n + 1) D * ((n : R) + 1)) * h1

end QOU.BraidsAndKnots.StrandSeries
