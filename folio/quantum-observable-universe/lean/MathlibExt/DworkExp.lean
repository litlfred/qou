import Mathlib.RingTheory.PowerSeries.WellKnown
import Mathlib.RingTheory.PowerSeries.Derivative
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.RingTheory.PowerSeries.Exp

/-!
# Exponential series for the Gross–Koblitz formula

Formal power series over a `ℚ`-algebra, with every statement free of denominators. `expPow d y` is
`exp(y X^d)`, built from the coefficients of Mathlib's `PowerSeries.exp`; these series multiply as
exponentials (`expPow_mul`). The coefficients `c_n` of `exp(X + X^p / p)` (`dworkCoeff`) satisfy
`n c_n = c_{n-1} + c_{n-p}` (`dworkCoeff_rec`), and, for `a < p`,
`(a + p m)! Σ_k C(m, k) (-p)^k k! c_{a + p k} = (-p)^m m!` (`sum_choose_dworkCoeff`): the
coefficient of `X^{a + p m}` in `exp(X + X^p / p) · exp(-X^p / p) = exp(X)`.
-/

set_option autoImplicit false
open Finset PowerSeries

namespace DworkExp
variable {A : Type*} [CommRing A]

/-- `(k + l)! = C(k + l, k) k! l!`. -/
theorem factorial_add_eq (k l : ℕ) :
    ((k + l).factorial : ℚ) = (k + l).choose k * k.factorial * l.factorial := by
  have := Nat.choose_mul_factorial_mul_factorial (Nat.le_add_right k l)
  rw [Nat.add_sub_cancel_left] at this
  exact_mod_cast this.symm

/-- The series `g(X^d)`, for a series `g` given by its coefficients. -/
theorem mk_dvd_mul_mk_dvd {d : ℕ} (hd : d ≠ 0) (g h : ℕ → A) :
    (mk fun n => if d ∣ n then g (n / d) else 0) * (mk fun n => if d ∣ n then h (n / d) else 0)
      = mk fun n => if d ∣ n then ∑ x ∈ antidiagonal (n / d), g x.1 * h x.2 else 0 := by
  have hd' := Nat.pos_of_ne_zero hd
  ext n
  rw [coeff_mul, coeff_mk]
  split_ifs with hn
  · obtain ⟨m, rfl⟩ := hn
    rw [Nat.mul_div_cancel_left _ hd']
    refine (sum_of_injOn (fun x : ℕ × ℕ => (d * x.1, d * x.2)) ?_ ?_ ?_ ?_).symm
    · rintro ⟨a, b⟩ - ⟨a', b'⟩ - h
      simp only [Prod.mk.injEq] at h
      exact Prod.ext (Nat.eq_of_mul_eq_mul_left hd' h.1) (Nat.eq_of_mul_eq_mul_left hd' h.2)
    · rintro ⟨a, b⟩ h
      rw [mem_coe, mem_antidiagonal] at h ⊢
      rw [← h, mul_add]
    · rintro ⟨a, b⟩ h h'
      rw [mem_antidiagonal] at h
      rw [coeff_mk, coeff_mk]
      by_cases ha : d ∣ a
      · by_cases hb : d ∣ b
        · obtain ⟨a, rfl⟩ := ha
          obtain ⟨b, rfl⟩ := hb
          exact absurd ⟨(a, b), by
            simpa [← mul_add, hd] using h, rfl⟩ h'
        · rw [if_neg hb, mul_zero]
      · rw [if_neg ha, zero_mul]
    · rintro ⟨a, b⟩ -
      simp only [coeff_mk, dvd_mul_right, if_true, Nat.mul_div_cancel_left _ hd']
  · refine sum_eq_zero fun x hx => ?_
    rw [mem_antidiagonal] at hx
    rw [coeff_mk, coeff_mk]
    by_cases ha : d ∣ x.1
    · rw [if_neg fun hb => hn (hx ▸ dvd_add ha hb), mul_zero]
    · rw [if_neg ha, zero_mul]

/-- `n! · (1/n!) = 1` for the coefficients of Mathlib's exponential. -/
theorem factorial_mul_coeff_exp (n : ℕ) : (n.factorial : ℚ) * coeff n (exp ℚ) = 1 := by
  rw [coeff_exp, Algebra.algebraMap_self_apply]
  exact mul_one_div_cancel (Nat.cast_ne_zero.mpr n.factorial_ne_zero)

/-- The coefficients of `exp` multiply as `1/k! · 1/l! = C(k + l, k) / (k + l)!`. -/
theorem coeff_exp_mul_coeff_exp (k l : ℕ) :
    coeff k (exp ℚ) * coeff l (exp ℚ) = ((k + l).choose k : ℕ) * coeff (k + l) (exp ℚ) := by
  have h1 := factorial_mul_coeff_exp k
  have h2 := factorial_mul_coeff_exp l
  have h3 := factorial_mul_coeff_exp (k + l)
  rw [factorial_add_eq] at h3
  linear_combination (-(coeff k (exp ℚ) * coeff l (exp ℚ))) * h3
    + ((k + l).choose k * coeff (k + l) (exp ℚ) * (l.factorial * coeff l (exp ℚ))) * h1
    + ((k + l).choose k * coeff (k + l) (exp ℚ)) * h2

/-- `(m + 1) · 1/(m + 1)! = 1/m!`. -/
theorem succ_mul_coeff_exp (m : ℕ) :
    ((m : ℚ) + 1) * coeff (m + 1) (exp ℚ) = coeff m (exp ℚ) := by
  have h1 := factorial_mul_coeff_exp m
  have h2 := factorial_mul_coeff_exp (m + 1)
  rw [Nat.factorial_succ, Nat.cast_mul] at h2
  have h3 : (m.factorial : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr m.factorial_ne_zero
  refine mul_left_cancel₀ h3 ?_
  push_cast at h2
  linear_combination h2 - h1

variable [Algebra ℚ A]

/-- The series `exp(y X^d)`. -/
noncomputable def expPow (d : ℕ) (y : A) : A⟦X⟧ :=
  mk fun n => if d ∣ n then y ^ (n / d) * algebraMap ℚ A (coeff (n / d) (exp ℚ)) else 0

theorem coeff_expPow_mul {d : ℕ} (hd : d ≠ 0) (y : A) (m : ℕ) :
    coeff (d * m) (expPow d y) = y ^ m * algebraMap ℚ A (coeff m (exp ℚ)) := by
  rw [expPow, coeff_mk, if_pos (dvd_mul_right _ _), Nat.mul_div_cancel_left _ (Nat.pos_of_ne_zero hd)]

theorem coeff_expPow_of_not_dvd {d n : ℕ} (h : ¬ d ∣ n) (y : A) : coeff n (expPow d y) = 0 := by
  rw [expPow, coeff_mk, if_neg h]

theorem coeff_expPow_one (y : A) (n : ℕ) :
    coeff n (expPow 1 y) = y ^ n * algebraMap ℚ A (coeff n (exp ℚ)) := by
  simpa only [one_mul] using coeff_expPow_mul one_ne_zero y n

theorem expPow_mul {d : ℕ} (hd : d ≠ 0) (y z : A) :
    expPow d y * expPow d z = expPow d (y + z) := by
  rw [expPow, expPow, mk_dvd_mul_mk_dvd hd (fun n => y ^ n * algebraMap ℚ A (coeff n (exp ℚ)))
    (fun n => z ^ n * algebraMap ℚ A (coeff n (exp ℚ))), expPow]
  congr 1; ext n
  split_ifs
  · rw [(Commute.all y z).add_pow', sum_mul]
    refine sum_congr rfl fun x hx => ?_
    rw [mem_antidiagonal] at hx
    rw [nsmul_eq_mul, ← hx, ← map_natCast (algebraMap ℚ A)]
    have := coeff_exp_mul_coeff_exp x.1 x.2
    have h2 := congrArg (algebraMap ℚ A) this
    rw [map_mul, map_mul] at h2
    linear_combination (y ^ x.1 * z ^ x.2) * h2
  · rfl

theorem expPow_zero (d : ℕ) (hd : d ≠ 0) : expPow d (0 : A) = 1 := by
  ext n
  rw [expPow, coeff_mk, coeff_one]
  by_cases hn : n = 0
  · subst hn; simp
  · rw [if_neg hn]
    split_ifs with h
    · rw [zero_pow (Nat.div_ne_zero_iff.mpr ⟨hd, Nat.le_of_dvd (Nat.pos_of_ne_zero hn) h⟩), zero_mul]
    · rfl

theorem expPow_pow {d : ℕ} (hd : d ≠ 0) (y : A) (m : ℕ) :
    expPow d y ^ m = expPow d (m * y) := by
  induction m with
  | zero => rw [pow_zero, Nat.cast_zero, zero_mul, expPow_zero d hd]
  | succ m ih => rw [pow_succ, ih, expPow_mul hd]; congr 1; push_cast; ring

/-- The derivative of `exp(y X^d)`, with `d = e + 1`. -/
theorem derivative_expPow (e : ℕ) (y : A) :
    derivative (R := A) (expPow (e + 1) y) = C (((e + 1 : ℕ) : A) * y) * (X ^ e * expPow (e + 1) y) := by
  ext n
  rw [coeff_derivative, coeff_C_mul, coeff_X_pow_mul', expPow, coeff_mk, coeff_mk]
  by_cases h : e + 1 ∣ n + 1
  · obtain ⟨m, hm⟩ := h
    obtain ⟨m, rfl⟩ : ∃ k, m = k + 1 := Nat.exists_eq_succ_of_ne_zero (by rintro rfl; omega)
    have hn : n = (e + 1) * m + e := by rw [mul_add] at hm; omega
    subst hn
    rw [if_pos ⟨m + 1, hm⟩, if_pos (Nat.le_add_left _ _), Nat.add_sub_cancel, if_pos ⟨m, rfl⟩,
      hm, Nat.mul_div_cancel_left _ e.succ_pos, Nat.mul_div_cancel_left _ e.succ_pos]
    have h1 : coeff (m + 1) (exp ℚ) * (((e + 1) * m + e : ℕ) + 1)
        = ((e + 1 : ℕ) : ℚ) * coeff m (exp ℚ) := by
      push_cast; linear_combination ((e : ℚ) + 1) * succ_mul_coeff_exp m
    have h2 := congrArg (algebraMap ℚ A) h1
    simp only [map_mul, map_add, map_natCast, map_one] at h2
    linear_combination y ^ (m + 1) * h2
  · rw [if_neg h, zero_mul]
    split_ifs with h1 h2
    · refine absurd ?_ h
      obtain ⟨m, hm⟩ := h2
      exact ⟨m + 1, by rw [mul_add, ← hm]; omega⟩
    · rw [mul_zero]
    · rw [mul_zero]

/-- The coefficients of `exp(X + X^p / p)`. -/
noncomputable def dworkCoeff (p n : ℕ) : ℚ :=
  coeff n (expPow 1 (1 : ℚ) * expPow p (1 / p : ℚ))

theorem dworkCoeff_rec {p : ℕ} (hp : p ≠ 0) (n : ℕ) :
    ((n + p : ℕ) : ℚ) * dworkCoeff p (n + p) = dworkCoeff p (n + p - 1) + dworkCoeff p n := by
  obtain ⟨e, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hp
  have h := Derivation.leibniz (derivative (R := ℚ)) (expPow 1 (1 : ℚ)) (expPow (e + 1) (1 / (e + 1 : ℕ) : ℚ))
  rw [derivative_expPow, show derivative (R := ℚ) (expPow 1 (1 : ℚ)) = expPow 1 1 by
    have := derivative_expPow 0 (1 : ℚ)
    rw [this]; simp] at h
  have h1 := congrArg (coeff (n + e)) h
  rw [coeff_derivative, mul_one_div_cancel (Nat.cast_ne_zero.mpr e.succ_ne_zero), map_one, one_mul,
    smul_eq_mul, smul_eq_mul, map_add, ← mul_assoc, mul_comm _ (X ^ e), mul_assoc,
    coeff_X_pow_mul, mul_comm (expPow (e + 1) _) (expPow 1 _)] at h1
  rw [Nat.succ_eq_add_one, ← add_assoc, Nat.add_sub_cancel, mul_comm, Nat.cast_succ]
  exact h1.trans (add_comm _ _)

/-- `(a + p m)! · Σ_k C(m, k) (-p)^k k! c_{a + p k} = (-p)^m m!`, for `a < p`: the coefficient of
`X^{a + p m}` in `exp(X + X^p / p) · exp(-X^p / p) = exp(X)`. -/
theorem sum_choose_dworkCoeff {p a : ℕ} (ha : a < p) (m : ℕ) :
    ((a + p * m).factorial : ℚ) *
      ∑ k ∈ range (m + 1), (m.choose k : ℚ) * ((-(p : ℚ)) ^ k * k.factorial * dworkCoeff p (a + p * k))
      = (-(p : ℚ)) ^ m * m.factorial := by
  have hp : p ≠ 0 := by omega
  have hp0 : (p : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr hp
  have h : (expPow 1 (1 : ℚ) * expPow p (1 / p : ℚ)) * expPow p (-(1 / p) : ℚ) = expPow 1 1 := by
    rw [mul_assoc, expPow_mul hp, add_neg_cancel, expPow_zero p hp, mul_one]
  have h1 := congrArg (coeff (a + p * m)) h
  rw [coeff_mul, coeff_expPow_one, one_pow, one_mul] at h1
  have h2 : ∑ k ∈ range (m + 1), dworkCoeff p (a + p * k)
      * ((-(1 / p) : ℚ) ^ (m - k) * coeff (m - k) (exp ℚ)) = coeff (a + p * m) (exp ℚ) := by
    refine Eq.trans ?_ h1
    refine sum_of_injOn (fun k => (a + p * k, p * (m - k))) ?_ ?_ ?_ ?_
    · intro k hk l hl hkl
      simp only [Prod.mk.injEq] at hkl
      exact Nat.eq_of_mul_eq_mul_left (Nat.pos_of_ne_zero hp) (by omega)
    · intro k hk
      simp only [coe_range, Set.mem_Iio] at hk
      rw [mem_coe, mem_antidiagonal]
      rw [add_assoc, ← mul_add, Nat.add_sub_cancel' (by omega)]
    · rintro ⟨i, l⟩ h3 h4
      rw [mem_antidiagonal] at h3
      by_cases h5 : p ∣ l
      · obtain ⟨l, rfl⟩ := h5
        refine absurd ?_ h4
        have h6 : l ≤ m := by
          by_contra h7
          have := Nat.mul_le_mul_left p (show m + 1 ≤ l by omega)
          rw [mul_add] at this; simp only at h3; omega
        refine ⟨m - l, by simp only [coe_range, Set.mem_Iio]; omega, ?_⟩
        have h7 : p * m = p * (m - l) + p * l := by rw [← mul_add, Nat.sub_add_cancel h6]
        simp only at h3
        exact Prod.ext (by simp only; omega) (by simp only [Nat.sub_sub_self h6])
      · rw [coeff_expPow_of_not_dvd h5, mul_zero]
    · intro k _
      rw [coeff_expPow_mul hp]
      rfl
  have h3 : ∑ k ∈ range (m + 1), (m.choose k : ℚ) * ((-(p : ℚ)) ^ k * k.factorial * dworkCoeff p (a + p * k))
      = (-(p : ℚ)) ^ m * m.factorial * coeff (a + p * m) (exp ℚ) := by
    rw [← h2, mul_sum]
    refine sum_congr rfl fun k hk => ?_
    obtain ⟨l, rfl⟩ := Nat.exists_eq_add_of_le (Nat.lt_succ_iff.mp (mem_range.mp hk))
    have h4 := factorial_mul_coeff_exp l
    have h5 : (-(p : ℚ)) ^ l * (-(1 / p)) ^ l = 1 := by
      rw [← mul_pow, neg_mul_neg, mul_one_div_cancel hp0, one_pow]
    rw [Nat.add_sub_cancel_left, factorial_add_eq, pow_add]
    set u := coeff l (exp ℚ)
    set v := (-(1 / p) : ℚ) ^ l
    linear_combination (-(((k + l).choose k : ℚ) * (-(p : ℚ)) ^ k * k.factorial * dworkCoeff p (a + p * k)))
      * (((-(p : ℚ)) ^ l * v) * h4 + h5)
  rw [h3]
  linear_combination ((-(p : ℚ)) ^ m * m.factorial) * factorial_mul_coeff_exp (a + p * m)

/-- The coefficients of `exp(x + x^p / p)` as a series in `x`. -/
theorem coeff_expPow_mul_expPow {A : Type*} [CommRing A] [Algebra ℚ A] {p : ℕ} (hp : p ≠ 0) (x : A)
    (n : ℕ) :
    coeff n (expPow 1 x * expPow p (x ^ p * algebraMap ℚ A (1 / p)))
      = x ^ n * algebraMap ℚ A (dworkCoeff p n) := by
  rw [dworkCoeff, coeff_mul, coeff_mul, map_sum, mul_sum]
  refine sum_congr rfl fun y hy => ?_
  rw [mem_antidiagonal] at hy
  rw [coeff_expPow_one, coeff_expPow_one, one_pow, one_mul, Algebra.algebraMap_self_apply]
  by_cases h : p ∣ y.2
  · obtain ⟨m, hm⟩ := h
    rw [← hy, hm, coeff_expPow_mul hp, coeff_expPow_mul hp, Algebra.algebraMap_self_apply, map_mul,
      map_mul, map_pow, mul_pow, pow_add, pow_mul]
    ring
  · rw [coeff_expPow_of_not_dvd h, coeff_expPow_of_not_dvd h, mul_zero, mul_zero, map_zero, mul_zero]

end DworkExp
