/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import Mathlib.RingTheory.HahnSeries.PowerSeries
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Algebra.Order.AbsoluteValue.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Real.Basic

/-!
# Convergent Laurent series over a ring with an absolute value

Let `k` be a commutative ring with an absolute value `v`. A power series is convergent if its
coefficients are bounded by a geometric sequence, `v (f_n) ≤ C R^n`. These series form a ring, and
so do the Laurent series `x^{-m} f` with `f` convergent. This ring is `ConvLaurent v`; for `k = ℂ`
it is the field `ℂ({x})` of the germs of meromorphic functions at `0`.

* `isUnit_of_isUnit_coeff_zero`: a convergent power series with an invertible constant term `u` has
  a convergent inverse;
* `bound_of_majorant`: the estimate behind it. If each term is at most `A` times the sum of the
  previous ones with the weights `R^{n-j}`, then the sequence grows at most like `(R (1 + A))^n`.

No limit is taken: convergence is the geometric bound.

-- Ref: [vanderput2006] §3, the field `K = ℂ({z})`.
-/

set_option autoImplicit false

namespace MathlibExt.QDifferenceModule

variable {k : Type*} [CommRing k] (v : AbsoluteValue k ℝ)

/-- A power series whose coefficients are bounded by a geometric sequence. -/
def IsConv (f : PowerSeries k) : Prop :=
  ∃ C R : ℝ, 0 ≤ C ∧ 1 ≤ R ∧ ∀ n, v (PowerSeries.coeff n f) ≤ C * R ^ n

variable {v}

theorem IsConv.add {f g : PowerSeries k} (hf : IsConv v f) (hg : IsConv v g) : IsConv v
    (f + g) := by
  obtain ⟨C, R, hC, hR, h⟩ := hf
  obtain ⟨C', R', hC', hR', h'⟩ := hg
  refine ⟨C + C', max R R', by positivity, hR.trans (le_max_left _ _), fun n => ?_⟩
  rw [map_add, add_mul]
  refine (v.add_le _ _).trans (add_le_add ((h n).trans ?_) ((h' n).trans ?_)) <;> gcongr
  · exact le_max_left _ _
  · exact le_max_right _ _

theorem IsConv.neg [IsDomain k] {f : PowerSeries k} (hf : IsConv v f) : IsConv v (-f) := by
  obtain ⟨C, R, hC, hR, h⟩ := hf
  exact ⟨C, R, hC, hR, fun n => by rw [map_neg, v.map_neg]; exact h n⟩

theorem isConv_C [IsDomain k] (a : k) : IsConv v (PowerSeries.C a) := by
  refine ⟨v a, 1, v.nonneg a, le_rfl, fun n => ?_⟩
  rw [PowerSeries.coeff_C, one_pow, mul_one]
  split_ifs
  · exact le_rfl
  · simp

theorem succ_le_two_pow (n : ℕ) : (n + 1 : ℝ) ≤ 2 ^ n := by exact_mod_cast Nat.lt_two_pow_self

theorem IsConv.mul [IsDomain k] {f g : PowerSeries k} (hf : IsConv v f) (hg : IsConv v g) :
    IsConv v (f * g) := by
  obtain ⟨C, R, hC, hR, h⟩ := hf
  obtain ⟨C', R', hC', hR', h'⟩ := hg
  have hR0 : 0 ≤ R := zero_le_one.trans hR
  have hR0' : 0 ≤ R' := zero_le_one.trans hR'
  refine ⟨C * C', 2 * (R * R'), by positivity, by nlinarith, fun n => ?_⟩
  rw [PowerSeries.coeff_mul]
  refine (v.sum_le _ _).trans ?_
  refine (Finset.sum_le_card_nsmul _ _ (C * C' * (R * R') ^ n) fun p hp => ?_).trans ?_
  · have hp' := Finset.HasAntidiagonal.mem_antidiagonal.1 hp
    rw [v.map_mul]
    calc v (PowerSeries.coeff p.1 f) * v (PowerSeries.coeff p.2 g)
        ≤ (C * R ^ p.1) * (C' * R' ^ p.2) :=
          mul_le_mul (h _) (h' _) (v.nonneg _) (by positivity)
      _ ≤ (C * R ^ n) * (C' * R' ^ n) := by
          gcongr <;> first | assumption | omega
      _ = C * C' * (R * R') ^ n := by rw [mul_pow]; ring
  · rw [Finset.Nat.card_antidiagonal, nsmul_eq_mul, mul_pow 2]
    have := succ_le_two_pow n
    calc ((n + 1 : ℕ) : ℝ) * (C * C' * (R * R') ^ n)
        ≤ 2 ^ n * (C * C' * (R * R') ^ n) := by push_cast; gcongr
      _ = _ := by ring

theorem isConv_X_pow [IsDomain k] (m : ℕ) : IsConv v (PowerSeries.X ^ m) := by
  refine ⟨1, 1, zero_le_one, le_rfl, fun n => ?_⟩
  rw [PowerSeries.coeff_X_pow, one_pow, mul_one]
  split_ifs <;> simp

/-- **A geometric majorant.** If `u_n ≤ A Σ_{j<n} R^{n-j} u_j` for `n ≥ 1`, then
`u_n ≤ u_0 (R (1 + A))^n`. -/
theorem bound_of_majorant (u : ℕ → ℝ) {A R : ℝ} (hA : 0 ≤ A) (hR : 0 ≤ R) (h0 : 0 ≤ u 0)
    (h : ∀ n, 0 < n → u n ≤ A * ∑ j ∈ Finset.range n, R ^ (n - j) * u j) (n : ℕ) :
    u n ≤ u 0 * (R * (1 + A)) ^ n := by
  have geom : ∀ n : ℕ, 1 + A * ∑ j ∈ Finset.range n, (1 + A) ^ j = (1 + A) ^ n := fun n => by
    induction n with
    | zero => simp
    | succ n ih => rw [Finset.sum_range_succ, mul_add, ← add_assoc, ih, pow_succ]; ring
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · simp
    refine (h n hn).trans ?_
    calc A * ∑ j ∈ Finset.range n, R ^ (n - j) * u j
        ≤ A * ∑ j ∈ Finset.range n, R ^ n * u 0 * (1 + A) ^ j := by
          refine mul_le_mul_of_nonneg_left (Finset.sum_le_sum fun j hj => ?_) hA
          have hj' := Finset.mem_range.1 hj
          calc R ^ (n - j) * u j ≤ R ^ (n - j) * (u 0 * (R * (1 + A)) ^ j) := by
                exact mul_le_mul_of_nonneg_left (ih j hj') (by positivity)
            _ = R ^ (n - j + j) * u 0 * (1 + A) ^ j := by rw [mul_pow, pow_add]; ring
            _ = _ := by rw [Nat.sub_add_cancel hj'.le]
      _ = R ^ n * u 0 * ((1 + A) ^ n - 1) := by rw [← geom n, ← Finset.mul_sum]; ring
      _ ≤ R ^ n * u 0 * (1 + A) ^ n := by gcongr; linarith
      _ = _ := by rw [mul_pow]; ring

/-- A convergent power series with an invertible constant term has a convergent inverse. -/
theorem IsConv.exists_mul_eq_one [IsDomain k] {f : PowerSeries k} (hf : IsConv v f) (u : k)
    (hu : u * PowerSeries.constantCoeff f = 1) : ∃ g, IsConv v g ∧ f * g = 1 := by
  obtain ⟨C, R, hC, hR, h⟩ := hf
  have hun : IsUnit f := PowerSeries.isUnit_iff_constantCoeff.2 (isUnit_iff_exists_inv'.2 ⟨u, hu⟩)
  obtain ⟨g, hg⟩ := hun.exists_right_inv
  refine ⟨g, ⟨v (PowerSeries.coeff 0 g), max 1 (R * (1 + v u * C)), v.nonneg _, le_max_left _ _,
    fun n => ?_⟩, hg⟩
  refine (bound_of_majorant (fun n => v (PowerSeries.coeff n g)) (A := v u * C) (R := R)
    (by positivity) (by positivity) (v.nonneg _) (fun n hn => ?_) n).trans
    (by gcongr; exact le_max_right _ _)
  have h1 : ∑ p ∈ Finset.HasAntidiagonal.antidiagonal n, PowerSeries.coeff p.1 f * PowerSeries.coeff p.2 g = 0 := by
    rw [← PowerSeries.coeff_mul, hg, PowerSeries.coeff_one, if_neg hn.ne']
  rw [Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk, ← Finset.sum_range_reflect,
    Finset.sum_range_succ] at h1
  simp only [Nat.succ_eq_add_one, Nat.add_sub_cancel, Nat.sub_self, Nat.sub_zero] at h1
  have h2 : PowerSeries.coeff n g = -(u * ∑ j ∈ Finset.range n,
      PowerSeries.coeff (n - j) f * PowerSeries.coeff j g) := by
    rw [PowerSeries.coeff_zero_eq_constantCoeff_apply] at h1
    have h3 : ∑ j ∈ Finset.range n,
        PowerSeries.coeff (n - j) f * PowerSeries.coeff (n - (n - j)) g =
        ∑ j ∈ Finset.range n, PowerSeries.coeff (n - j) f * PowerSeries.coeff j g :=
      Finset.sum_congr rfl fun j hj => by
        rw [Nat.sub_sub_self (Finset.mem_range.1 hj).le]
    rw [h3] at h1
    linear_combination u * h1 - PowerSeries.coeff n g * hu
  show v _ ≤ _
  rw [h2, v.map_neg, v.map_mul, mul_assoc, Finset.mul_sum]
  refine mul_le_mul_of_nonneg_left ((v.sum_le _ _).trans (Finset.sum_le_sum fun j _ => ?_))
      (v.nonneg _)
  rw [v.map_mul, ← mul_assoc]
  exact mul_le_mul_of_nonneg_right (h _) (v.nonneg _)

variable (v)

/-- The convergent Laurent series: `x^m f` is a convergent power series for some `m`. -/
def ConvLaurent [IsDomain k] : Subring (HahnSeries ℤ k) where
  carrier := {f | ∃ (m : ℕ) (p : PowerSeries k), IsConv v p ∧
    HahnSeries.ofPowerSeries ℤ k (PowerSeries.X ^ m) * f = HahnSeries.ofPowerSeries ℤ k p}
  zero_mem' := ⟨0, 0, by simpa using isConv_C (v := v) 0, by simp⟩
  one_mem' := ⟨0, 1, by simpa using isConv_C (v := v) 1, by simp⟩
  add_mem' := by
    rintro f g ⟨m, p, hp, hf⟩ ⟨m', p', hp', hg⟩
    refine ⟨m + m', PowerSeries.X ^ m' * p + PowerSeries.X ^ m * p',
      ((isConv_X_pow _).mul hp).add ((isConv_X_pow _).mul hp'), ?_⟩
    rw [map_add, map_mul, map_mul, ← hf, ← hg, pow_add, map_mul]; ring
  mul_mem' := by
    rintro f g ⟨m, p, hp, hf⟩ ⟨m', p', hp', hg⟩
    refine ⟨m + m', p * p', hp.mul hp', ?_⟩
    rw [map_mul, ← hf, ← hg, pow_add, map_mul]; ring
  neg_mem' := by
    rintro f ⟨m, p, hp, hf⟩
    exact ⟨m, -p, hp.neg, by rw [map_neg, ← hf]; ring⟩

end MathlibExt.QDifferenceModule
