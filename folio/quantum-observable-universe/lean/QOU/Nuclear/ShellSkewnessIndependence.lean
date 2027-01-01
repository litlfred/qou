import Mathlib.Algebra.Polynomial.Eval.SMul
import Mathlib.Algebra.Polynomial.Module.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

/-!
# The skewness of the closed shell term

Between two neighbouring closures the closed shell term is `A * (P - k S)`, in the filled fraction
`X` of the shell, with `A = (1 - X) a₀ + X a₁`, `P = 1 - 6 X (1 - X)` and `S = X (1 - X) (1 - 2 X)`.

* `eval_zero_shellTerm`, `eval_one_shellTerm`, `mean_profile`: the values at the two closures and
  the zero mean of the profile `P - k S` hold for every `k`. They leave `k` free.
* `mean_shellTerm`: the mean of the whole term is `k (a₁ - a₀) / 60`.
* `mean_shellTerm_eq_zero_iff`: if the two closure amplitudes differ, the term has mean zero over
  the shell exactly when `k = 0`.
* `existsUnique_skewness`: a linear condition that does not vanish on `A S` fixes one `k`. The
  value depends on the condition.

The mean is the functional on polynomials with `X ^ n ↦ 1 / (n + 1)`, the average over `[0, 1]`.
-/

namespace QOU.Nuclear.ShellSkewnessIndependence

open Polynomial

variable {K : Type*} [Field K]

/-- The amplitude, linear between the two closure values. -/
noncomputable def amplitude (a₀ a₁ : K) : K[X] := (1 - X) * C a₀ + X * C a₁

/-- The symmetric profile. -/
noncomputable def symmetricProfile : K[X] := 1 - 6 * X * (1 - X)

/-- The odd profile, zero at both closures and at mid-shell. -/
noncomputable def skewProfile : K[X] := X * (1 - X) * (1 - 2 * X)

/-- The closed shell term with skewness `k`. -/
noncomputable def shellTerm (a₀ a₁ k : K) : K[X] :=
  amplitude a₀ a₁ * (symmetricProfile - C k * skewProfile)

/-- The average over the shell, `X ^ n ↦ 1 / (n + 1)`. -/
noncomputable def mean : K[X] →ₗ[K] K :=
  Polynomial.lsum fun n => ((n : K) + 1)⁻¹ • LinearMap.id

theorem mean_C_mul_X_pow (a : K) (n : ℕ) : mean (C a * X ^ n) = a * ((n : K) + 1)⁻¹ := by
  rw [C_mul_X_pow_eq_monomial, mean, lsum_apply, sum_monomial_index _ _ (by simp)]
  simp [mul_comm]

/-- At the lower closure the term is the lower amplitude, for every `k`. -/
theorem eval_zero_shellTerm (a₀ a₁ k : K) : (shellTerm a₀ a₁ k).eval 0 = a₀ := by
  simp [shellTerm, amplitude, symmetricProfile, skewProfile]

/-- At the upper closure the term is the upper amplitude, for every `k`. -/
theorem eval_one_shellTerm (a₀ a₁ k : K) : (shellTerm a₀ a₁ k).eval 1 = a₁ := by
  simp [shellTerm, amplitude, symmetricProfile, skewProfile]

/-- The mean of the whole term. -/
theorem mean_shellTerm [CharZero K] (a₀ a₁ k : K) :
    mean (shellTerm a₀ a₁ k) = k * (a₁ - a₀) / 60 := by
  have e : shellTerm a₀ a₁ k = C a₀ * X ^ 0 + C (a₁ - 7 * a₀ - k * a₀) * X ^ 1
      + C (12 * a₀ - 6 * a₁ + 4 * k * a₀ - k * a₁) * X ^ 2
      + C (6 * a₁ - 6 * a₀ - 5 * k * a₀ + 3 * k * a₁) * X ^ 3
      + C (2 * k * a₀ - 2 * k * a₁) * X ^ 4 := by
    simp only [shellTerm, amplitude, symmetricProfile, skewProfile, C_add, C_sub, C_mul, C_ofNat]
    ring
  rw [e, map_add mean, map_add mean, map_add mean, map_add mean]
  simp only [mean_C_mul_X_pow]
  push_cast
  field_simp
  ring

/-- The profile alone, with both amplitudes `1`, has mean zero for every `k`. -/
theorem mean_profile [CharZero K] (k : K) :
    mean (symmetricProfile - C k * skewProfile : K[X]) = 0 := by
  have h := mean_shellTerm (1 : K) 1 k
  have e : shellTerm (1 : K) 1 k = symmetricProfile - C k * skewProfile := by
    simp [shellTerm, amplitude]
  rw [e] at h
  simpa using h

/-- If the closure amplitudes differ, the term has mean zero exactly when its skewness is zero. -/
theorem mean_shellTerm_eq_zero_iff [CharZero K] {a₀ a₁ : K} (h : a₀ ≠ a₁) (k : K) :
    mean (shellTerm a₀ a₁ k) = 0 ↔ k = 0 := by
  have h' : a₁ - a₀ ≠ 0 := sub_ne_zero.mpr h.symm
  rw [mean_shellTerm]
  simp [h']

/-- Different skewness gives a different term, so the closure values and the mean of the profile
do not determine the term. -/
theorem shellTerm_injective [CharZero K] {a₀ a₁ : K} (h : a₀ ≠ a₁) :
    Function.Injective (shellTerm a₀ a₁) := by
  intro k k' hk
  have h' : a₁ - a₀ ≠ 0 := sub_ne_zero.mpr h.symm
  have := congrArg mean hk
  rw [mean_shellTerm, mean_shellTerm] at this
  field_simp at this
  exact this

/-- A linear condition that does not vanish on the skew part fixes exactly one skewness. -/
theorem existsUnique_skewness (L : K[X] →ₗ[K] K) {a₀ a₁ : K}
    (h : L (amplitude a₀ a₁ * skewProfile) ≠ 0) :
    ∃! k, L (shellTerm a₀ a₁ k) = 0 := by
  have e : ∀ k, L (shellTerm a₀ a₁ k) =
      L (amplitude a₀ a₁ * symmetricProfile) - k * L (amplitude a₀ a₁ * skewProfile) := by
    intro k
    have : shellTerm a₀ a₁ k =
        amplitude a₀ a₁ * symmetricProfile - k • (amplitude a₀ a₁ * skewProfile) := by
      rw [shellTerm, smul_eq_C_mul]; ring
    rw [this, map_sub, map_smul, smul_eq_mul]
  refine ⟨L (amplitude a₀ a₁ * symmetricProfile) / L (amplitude a₀ a₁ * skewProfile), ?_, ?_⟩
  · simp only [e]; field_simp; ring
  · intro k hk
    simp only [e] at hk
    rw [eq_div_iff h]
    linear_combination -hk

end QOU.Nuclear.ShellSkewnessIndependence
