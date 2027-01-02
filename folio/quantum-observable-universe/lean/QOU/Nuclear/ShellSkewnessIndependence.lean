import Mathlib.Algebra.Polynomial.Eval.SMul
import Mathlib.Algebra.Polynomial.Module.Basic
import Mathlib.Algebra.Ring.Units
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

/-!
# The skewness of the closed shell term

Between two neighbouring closures the closed shell term is `A * (P - k S)`, in the filled fraction
`X` of the shell, with `A = (1 - X) a₀ + X a₁`, `P = 1 - 6 X (1 - X)` and `S = X (1 - X) (1 - 2 X)`.

* `eval_zero_shellTerm`, `eval_one_shellTerm`, `mean_profile`: the values at the two closures and
  the zero mean of the profile `P - k S` hold for every `k`. They leave `k` free.
* `mean_shellTerm`: the mean of the whole term is `k (a₁ - a₀) / 60`.
* `mean_shellTerm_eq_zero_iff`: if `a₁ - a₀` is a unit (and `60` is a unit), the term has mean
  zero over the shell exactly when `k = 0`.
* `existsUnique_skewness`: a linear condition that takes a unit value on `A S` fixes one `k`. The
  value depends on the condition.

The mean is the functional on polynomials with `X ^ n ↦ Ring.inverse (n + 1)`, the average over
`[0, 1]`. Over any `[CommRing K]` with `IsUnit (60 : K)` (equivalently `2, 3, 5` units).
-/

namespace QOU.Nuclear.ShellSkewnessIndependence

open Polynomial

variable {K : Type*} [CommRing K]

/-- The amplitude, linear between the two closure values. -/
noncomputable def amplitude (a₀ a₁ : K) : K[X] := (1 - X) * C a₀ + X * C a₁

/-- The symmetric profile. -/
noncomputable def symmetricProfile : K[X] := 1 - 6 * X * (1 - X)

/-- The odd profile, zero at both closures and at mid-shell. -/
noncomputable def skewProfile : K[X] := X * (1 - X) * (1 - 2 * X)

/-- The closed shell term with skewness `k`. -/
noncomputable def shellTerm (a₀ a₁ k : K) : K[X] :=
  amplitude a₀ a₁ * (symmetricProfile - C k * skewProfile)

/-- The average over the shell, `X ^ n ↦ Ring.inverse (n + 1)` (agrees with `1 / (n + 1)` over
any field). -/
noncomputable def mean : K[X] →ₗ[K] K :=
  Polynomial.lsum fun n => Ring.inverse ((n : K) + 1) • LinearMap.id

theorem mean_C_mul_X_pow (a : K) (n : ℕ) :
    mean (C a * X ^ n) = a * Ring.inverse ((n : K) + 1) := by
  rw [C_mul_X_pow_eq_monomial, mean, lsum_apply, sum_monomial_index _ _ (by simp)]
  simp [mul_comm]

/-- At the lower closure the term is the lower amplitude, for every `k`. -/
theorem eval_zero_shellTerm (a₀ a₁ k : K) : (shellTerm a₀ a₁ k).eval 0 = a₀ := by
  simp [shellTerm, amplitude, symmetricProfile, skewProfile]

/-- At the upper closure the term is the upper amplitude, for every `k`. -/
theorem eval_one_shellTerm (a₀ a₁ k : K) : (shellTerm a₀ a₁ k).eval 1 = a₁ := by
  simp [shellTerm, amplitude, symmetricProfile, skewProfile]

/-- The mean of the whole term (`60` a unit, so `2, 3, 4, 5, 60` are all units). -/
theorem mean_shellTerm (h60 : IsUnit (60 : K)) (a₀ a₁ k : K) :
    mean (shellTerm a₀ a₁ k) = k * (a₁ - a₀) * Ring.inverse (60 : K) := by
  have h2 : IsUnit (2 : K) :=
    isUnit_of_mul_isUnit_left (show IsUnit ((2 : K) * 30) by norm_num; exact h60)
  have h3 : IsUnit (3 : K) :=
    isUnit_of_mul_isUnit_left (show IsUnit ((3 : K) * 20) by norm_num; exact h60)
  have h4 : IsUnit (4 : K) :=
    isUnit_of_mul_isUnit_left (show IsUnit ((4 : K) * 15) by norm_num; exact h60)
  have h5 : IsUnit (5 : K) :=
    isUnit_of_mul_isUnit_left (show IsUnit ((5 : K) * 12) by norm_num; exact h60)
  have e : shellTerm a₀ a₁ k = C a₀ * X ^ 0 + C (a₁ - 7 * a₀ - k * a₀) * X ^ 1
      + C (12 * a₀ - 6 * a₁ + 4 * k * a₀ - k * a₁) * X ^ 2
      + C (6 * a₁ - 6 * a₀ - 5 * k * a₀ + 3 * k * a₁) * X ^ 3
      + C (2 * k * a₀ - 2 * k * a₁) * X ^ 4 := by
    simp only [shellTerm, amplitude, symmetricProfile, skewProfile, C_add, C_sub, C_mul, C_ofNat]
    ring
  rw [e, map_add mean, map_add mean, map_add mean, map_add mean]
  simp only [mean_C_mul_X_pow]
  norm_num
  apply h60.mul_left_cancel
  rw [mul_assoc, mul_left_comm (60 : K), Ring.mul_inverse_cancel _ h60, mul_one]
  have e2 := Ring.mul_inverse_cancel (2 : K) h2
  have e3 := Ring.mul_inverse_cancel (3 : K) h3
  have e4 := Ring.mul_inverse_cancel (4 : K) h4
  have e5 := Ring.mul_inverse_cancel (5 : K) h5
  linear_combination
    (30 * (a₁ - 7 * a₀ - k * a₀)) * e2
    + (20 * (12 * a₀ - 6 * a₁ + 4 * k * a₀ - k * a₁)) * e3
    + (15 * (6 * a₁ - 6 * a₀ - 5 * k * a₀ + 3 * k * a₁)) * e4
    + (12 * (2 * k * a₀ - 2 * k * a₁)) * e5

/-- The profile alone, with both amplitudes `1`, has mean zero for every `k`. -/
theorem mean_profile (h60 : IsUnit (60 : K)) (k : K) :
    mean (symmetricProfile - C k * skewProfile : K[X]) = 0 := by
  have h := mean_shellTerm h60 (1 : K) 1 k
  have e : shellTerm (1 : K) 1 k = symmetricProfile - C k * skewProfile := by
    simp [shellTerm, amplitude]
  rw [e] at h
  simpa using h

/-- If `a₁ - a₀` is a unit, the term has mean zero exactly when its skewness is zero. -/
theorem mean_shellTerm_eq_zero_iff (h60 : IsUnit (60 : K)) {a₀ a₁ : K}
    (h : IsUnit (a₁ - a₀)) (k : K) :
    mean (shellTerm a₀ a₁ k) = 0 ↔ k = 0 := by
  rw [mean_shellTerm h60, mul_assoc]
  exact (h.mul h60.ringInverse).mul_left_eq_zero

/-- Different skewness gives a different term, so the closure values and the mean of the profile
do not determine the term. -/
theorem shellTerm_injective (h60 : IsUnit (60 : K)) {a₀ a₁ : K} (h : IsUnit (a₁ - a₀)) :
    Function.Injective (shellTerm a₀ a₁) := by
  intro k k' hk
  have := congrArg mean hk
  rw [mean_shellTerm h60, mean_shellTerm h60, mul_assoc, mul_assoc] at this
  exact (h.mul h60.ringInverse).mul_right_cancel this

/-- A linear condition that takes a unit value on the skew part fixes exactly one skewness. -/
theorem existsUnique_skewness (L : K[X] →ₗ[K] K) {a₀ a₁ : K}
    (h : IsUnit (L (amplitude a₀ a₁ * skewProfile))) :
    ∃! k, L (shellTerm a₀ a₁ k) = 0 := by
  have e : ∀ k, L (shellTerm a₀ a₁ k) =
      L (amplitude a₀ a₁ * symmetricProfile) - k * L (amplitude a₀ a₁ * skewProfile) := by
    intro k
    have : shellTerm a₀ a₁ k =
        amplitude a₀ a₁ * symmetricProfile - k • (amplitude a₀ a₁ * skewProfile) := by
      rw [shellTerm, smul_eq_C_mul]; ring
    rw [this, map_sub, map_smul, smul_eq_mul]
  refine ⟨L (amplitude a₀ a₁ * symmetricProfile) * Ring.inverse (L (amplitude a₀ a₁ * skewProfile)),
    ?_, ?_⟩
  · simp only [e]
    rw [mul_assoc, Ring.inverse_mul_cancel _ h, mul_one, sub_self]
  · intro k hk
    simp only [e] at hk
    apply h.mul_right_cancel
    rw [mul_assoc, Ring.inverse_mul_cancel _ h, mul_one]
    linear_combination -hk

end QOU.Nuclear.ShellSkewnessIndependence
