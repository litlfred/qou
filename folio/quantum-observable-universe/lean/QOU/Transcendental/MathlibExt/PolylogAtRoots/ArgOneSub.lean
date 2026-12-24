import Mathlib.Analysis.SpecialFunctions.Complex.Log

/-!
# The argument of `1 - ζ`

For a root of unity `ζ ≠ 1` the square of `(1 - ζ) / |1 - ζ|` is `-ζ`. So the argument of `1 - ζ` is a rational
multiple of `π`.

Archimedean step: T3 `arg_one_sub_mem`: the period of the exponential function.
-/

set_option autoImplicit false

/-- For `ζ` on the unit circle with `ζ ^ N = 1`, the argument of `1 - ζ` is a rational multiple of `π`. -/
theorem arg_one_sub_mem {N : ℕ} (hN : 1 ≤ N) {ζ : ℂ} (hζ : ζ ^ N = 1) (h1 : ζ ≠ 1) :
    ∃ r : ℚ, Complex.arg (1 - ζ) = r * Real.pi := by
  set z : ℂ := 1 - ζ with hz
  have hz0 : z ≠ 0 := sub_ne_zero.2 (Ne.symm h1)
  have hnorm : ‖ζ‖ = 1 := (pow_eq_one_iff_of_nonneg (norm_nonneg ζ) (by omega : N ≠ 0)).1
    (by rw [← norm_pow, hζ, norm_one])
  have hsq : z ^ 2 = -ζ * (‖z‖ : ℂ) ^ 2 := by
    have hc : (starRingEnd ℂ) ζ * ζ = 1 := by
      rw [mul_comm, Complex.mul_conj, Complex.normSq_eq_norm_sq, hnorm]; norm_num
    have h2 : (‖z‖ : ℂ) ^ 2 = z * (starRingEnd ℂ) z := by
      rw [Complex.mul_conj, Complex.normSq_eq_norm_sq]; push_cast; rfl
    rw [h2, hz, map_sub, map_one]; linear_combination (ζ - 1) * hc
  have hpol : (‖z‖ : ℂ) * Complex.exp (Complex.arg z * Complex.I) = z := Complex.norm_mul_exp_arg_mul_I z
  have hn0 : (‖z‖ : ℂ) ≠ 0 := by exact_mod_cast norm_ne_zero_iff.2 hz0
  have hexp : Complex.exp (Complex.arg z * Complex.I) ^ 2 = -ζ := by
    have : (‖z‖ : ℂ) ^ 2 * Complex.exp (Complex.arg z * Complex.I) ^ 2 = (‖z‖ : ℂ) ^ 2 * -ζ := by
      rw [← mul_pow, hpol, hsq]; ring
    exact mul_left_cancel₀ (pow_ne_zero 2 hn0) this
  have hone : Complex.exp ((4 * N : ℕ) * (Complex.arg z * Complex.I)) = 1 := by
    rw [Complex.exp_nat_mul, show 4 * N = 2 * (2 * N) by ring, pow_mul, hexp, pow_mul, neg_sq, ← pow_mul, mul_comm 2 N,
      pow_mul, hζ, one_pow]
  obtain ⟨k, hk⟩ := Complex.exp_eq_one_iff.1 hone
  have hNr : (N : ℝ) ≠ 0 := by exact_mod_cast (by omega : N ≠ 0)
  have him := congrArg Complex.im hk
  refine ⟨k / (2 * N), ?_⟩
  have h3 : (4 * N : ℝ) * Complex.arg z = k * (2 * Real.pi) := by
    have hl : ((4 * N : ℕ) * (Complex.arg z * Complex.I) : ℂ) =
        (((4 * N : ℝ) * Complex.arg z : ℝ) : ℂ) * Complex.I := by
      push_cast; ring
    have hr : (k * (2 * Real.pi * Complex.I) : ℂ) = ((k * (2 * Real.pi) : ℝ) : ℂ) * Complex.I := by push_cast; ring
    rw [hl, hr, Complex.im_ofReal_mul, Complex.im_ofReal_mul] at him
    simpa using him
  push_cast
  field_simp
  linear_combination h3 / 2
