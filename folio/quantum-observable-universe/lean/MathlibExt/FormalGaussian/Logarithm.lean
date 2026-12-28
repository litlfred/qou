import MathlibExt.FormalGaussian.Average
import MathlibExt.PowerSeriesChainRule

/-!
# Logarithms of power series with bounded denominators

Over a commutative `ℚ`-algebra a power series with constant term `1` is the exponential of exactly
one series without constant term. If the coefficient of `X^n` of the exponential has denominator at
most `d^(N n)`, then so has that of the logarithm.

-- Ref: [dimofte-garoufalidis-2013] arXiv:1202.6268, Remark 1.10.
-/

set_option autoImplicit false

open Finset PowerSeries

namespace MathlibExt.FormalGaussian

variable {K : Type*} [CommRing K] [Algebra ℚ K]

theorem derivative_exp : d⁄dX K (exp K) = exp K := by
  ext n
  rw [coeff_derivative, ← Nat.cast_succ, coeff_exp_succ]

theorem constantCoeff_exp_subst {S : K⟦X⟧} (h0 : constantCoeff S = 0) :
    constantCoeff ((exp K).subst S) = 1 := by
  have hc := HasSubst.of_constantCoeff_zero' h0
  obtain ⟨g, hg⟩ : (X : K⟦X⟧) ∣ exp K - 1 := X_dvd_iff.2 (by simp)
  rw [show exp K = 1 + X * g by rw [← hg]; ring, subst_add hc, subst_mul hc, subst_X hc,
    ← coe_substAlgHom hc, map_one, map_add, map_mul, h0, zero_mul, add_zero, map_one]

omit [Algebra ℚ K] in
/-- The recursion that determines a series from its logarithmic derivative. -/
theorem newton_log {g S : K⟦X⟧} (h1 : constantCoeff g = 1) (h : d⁄dX K g = g * d⁄dX K S) (m : ℕ) :
    ((m + 1 : ℕ) : K) * coeff (m + 1) S = ((m + 1 : ℕ) : K) * coeff (m + 1) g -
      ∑ k ∈ range m, coeff (m - k) g * (((k + 1 : ℕ) : K) * coeff (k + 1) S) := by
  have h2 := congrArg (coeff m) h
  rw [mul_comm g, coeff_mul, Nat.sum_antidiagonal_eq_sum_range_succ_mk, sum_range_succ] at h2
  simp only [coeff_derivative, Nat.sub_self, coeff_zero_eq_constantCoeff_apply, h1] at h2
  have h3 : ∑ k ∈ range m, coeff (m - k) g * (((k + 1 : ℕ) : K) * coeff (k + 1) S) =
      ∑ k ∈ range m, coeff (k + 1) S * ((k : K) + 1) * coeff (m - k) g :=
    sum_congr rfl fun k _ => by push_cast; ring
  rw [h3]
  push_cast
  linear_combination -h2

theorem natCast_mul_cancel {a b : K} (m : ℕ) (h : ((m + 1 : ℕ) : K) * a = ((m + 1 : ℕ) : K) * b) :
    a = b := by
  have h1 : algebraMap ℚ K (1 / (m + 1 : ℕ)) * ((m + 1 : ℕ) : K) = 1 := by
    rw [← map_natCast (algebraMap ℚ K), ← map_mul, one_div,
      inv_mul_cancel₀ (Nat.cast_ne_zero.2 m.succ_ne_zero), map_one]
  calc a = algebraMap ℚ K (1 / (m + 1 : ℕ)) * (((m + 1 : ℕ) : K) * a) := by
        rw [← mul_assoc, h1, one_mul]
    _ = b := by rw [h, ← mul_assoc, h1, one_mul]

theorem derivative_exp_subst {S : K⟦X⟧} (h0 : constantCoeff S = 0) :
    d⁄dX K ((exp K).subst S) = (exp K).subst S * d⁄dX K S := by
  rw [derivative_subst_eq h0, derivative_exp]

/-- **Logarithms.** A series `g` with constant term `1` is the exponential of exactly one series `S`
without constant term. -/
theorem existsUnique_log {g : K⟦X⟧} (hg : constantCoeff g = 1) :
    ∃! S : K⟦X⟧, constantCoeff S = 0 ∧ (exp K).subst S = g := by
  obtain ⟨u, hu⟩ : IsUnit g := isUnit_iff_constantCoeff.2 (by rw [hg]; exact isUnit_one)
  obtain ⟨S, h0, hS⟩ : ∃ S : K⟦X⟧, constantCoeff S = 0 ∧ d⁄dX K g = g * d⁄dX K S := by
    set r : K⟦X⟧ := (↑u⁻¹ : K⟦X⟧) * d⁄dX K g with hr
    refine ⟨X * mk fun n => algebraMap ℚ K (1 / (n + 1 : ℕ)) * coeff n r, by simp, ?_⟩
    have h1 : d⁄dX K (X * mk fun n => algebraMap ℚ K (1 / (n + 1 : ℕ)) * coeff n r) = r := by
      ext n
      rw [coeff_derivative, coeff_succ_X_mul, coeff_mk, mul_right_comm, ← Nat.cast_succ,
        ← map_natCast (algebraMap ℚ K), ← map_mul, one_div,
        inv_mul_cancel₀ (Nat.cast_ne_zero.2 n.succ_ne_zero), map_one, one_mul]
    rw [h1, hr, ← mul_assoc, ← hu, Units.mul_inv, one_mul]
  -- a series is determined by its logarithmic derivative
  have huniq : ∀ {a b T : K⟦X⟧}, constantCoeff a = 1 → constantCoeff b = 1 →
      d⁄dX K a = a * d⁄dX K T → d⁄dX K b = b * d⁄dX K T → a = b := by
    intro a b T ha hb hda hdb
    ext n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
    rcases n with _ | m
    · rw [coeff_zero_eq_constantCoeff_apply, coeff_zero_eq_constantCoeff_apply, ha, hb]
    refine natCast_mul_cancel m ?_
    have h1 := newton_log ha hda m
    have h2 := newton_log hb hdb m
    rw [sum_congr rfl fun k _ => by rw [ih (m - k) (by omega)]] at h1
    linear_combination h2 - h1
  refine ⟨S, ⟨h0, huniq (constantCoeff_exp_subst h0) hg (derivative_exp_subst h0) hS⟩, ?_⟩
  rintro T ⟨hT0, hT⟩
  have hdT := derivative_exp_subst hT0
  rw [hT] at hdT
  ext n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  rcases n with _ | m
  · rw [coeff_zero_eq_constantCoeff_apply, coeff_zero_eq_constantCoeff_apply, h0, hT0]
  refine natCast_mul_cancel m ?_
  rw [newton_log hg hdT, newton_log hg hS]
  exact congrArg _ (sum_congr rfl fun k hk => by
    rw [ih (k + 1) (by have := mem_range.1 hk; omega)])

/-- If the coefficient of `X^n` of `g` has denominator at most `d^(3n)`, then so has that of its
logarithm. -/
theorem log_mem {P : Subring K} (hP : ∀ r : ℚ, algebraMap ℚ K r ∈ P) {d : K} {N : ℕ} {S : K⟦X⟧}
    (h0 : constantCoeff S = 0) (h : ∀ n, d ^ (N * n) * coeff n ((exp K).subst S) ∈ P) :
    ∀ n, d ^ (N * n) * coeff n S ∈ P := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  rcases n with _ | m
  · simp [h0]
  have h1 : algebraMap ℚ K (1 / (m + 1 : ℕ)) * ((m + 1 : ℕ) : K) = 1 := by
    rw [← map_natCast (algebraMap ℚ K), ← map_mul, one_div,
      inv_mul_cancel₀ (Nat.cast_ne_zero.2 m.succ_ne_zero), map_one]
  have h2 : ((m + 1 : ℕ) : K) * (d ^ (N * (m + 1)) * coeff (m + 1) S) ∈ P := by
    rw [mul_left_comm, newton_log (constantCoeff_exp_subst h0) (derivative_exp_subst h0),
      mul_sub, mul_sum]
    refine P.sub_mem ?_ (P.sum_mem fun k hk => ?_)
    · rw [mul_left_comm]
      exact P.mul_mem (natCast_mem P _) (h _)
    · have hk' := mem_range.1 hk
      have h3 := P.mul_mem (P.mul_mem (h (m - k)) (natCast_mem P (k + 1))) (ih (k + 1) (by omega))
      convert h3 using 1
      rw [show N * (m + 1) = N * (m - k) + N * (k + 1) by rw [← mul_add]; congr 1; omega, pow_add]
      ring
  have h3 := P.mul_mem (hP (1 / (m + 1 : ℕ))) h2
  rwa [← mul_assoc, h1, one_mul] at h3

end MathlibExt.FormalGaussian
