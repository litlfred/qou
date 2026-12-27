/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.NumberTheory.Padics.MahlerBasis

/-!
# The function `x ↦ x^{-n}` on the `p`-adic units

`invPow p n` is `x^{-n}` on `ℤ_p^×` and `0` on `p ℤ_p`. It is `1`-Lipschitz, so translation by `p^m`
moves it by at most `p^{-m}` (`norm_translate_invPow_sub_le`). It is the integrand in Coleman's
formula for the `p`-adic polylogarithm. The ring of values is any normed commutative `ℚ_p`-algebra.

-- Ref: [besser2000] library/arxiv-math-0006051v1, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.PadicPolylog

open PadicInt

variable {p : ℕ} [hp : Fact p.Prime] {R : Type*} [NormedCommRing R] [NormOneClass R]
  [NormedAlgebra ℚ_[p] R]

/-- The structure map `ℤ_p → R` of a normed `ℚ_p`-algebra. -/
noncomputable def coeff (p : ℕ) [Fact p.Prime] (R : Type*) [NormedCommRing R]
    [NormedAlgebra ℚ_[p] R] : ℤ_[p] →+* R :=
  (algebraMap ℚ_[p] R).comp (algebraMap ℤ_[p] ℚ_[p])

theorem norm_coeff (x : ℤ_[p]) : ‖coeff p R x‖ = ‖x‖ := by
  simp [coeff, norm_algebraMap']

theorem norm_pow_le_one {z : R} (hz : ‖z‖ ≤ 1) (k : ℕ) : ‖z ^ k‖ ≤ 1 :=
  (_root_.norm_pow_le z k).trans (pow_le_one₀ (norm_nonneg _) hz)

theorem norm_mul_le_one {x y : R} (hx : ‖x‖ ≤ 1) (hy : ‖y‖ ≤ 1) : ‖x * y‖ ≤ 1 :=
  (norm_mul_le x y).trans (mul_le_one₀ hx (norm_nonneg _) hy)

theorem norm_mul_le_left {x y : R} (hy : ‖y‖ ≤ 1) : ‖x * y‖ ≤ ‖x‖ :=
  (norm_mul_le x y).trans (mul_le_of_le_one_right (norm_nonneg _) hy)

include p in
theorem norm_natCast_le (a : ℕ) : ‖(a : R)‖ ≤ 1 := by
  rw [← map_natCast (coeff p R) a, norm_coeff]; exact PadicInt.norm_le_one _

theorem norm_one_le_one : ‖(1 : R)‖ ≤ 1 := norm_one.le

/-- Translation by a natural number. -/
noncomputable def translate (N : ℕ) (g : C(ℤ_[p], ℤ_[p])) : C(ℤ_[p], ℤ_[p]) :=
  g.comp ⟨fun x => x + N, by fun_prop⟩

/-- `x ↦ x^{-n}` on `ℤ_p^×`, extended by zero. -/
noncomputable def invPowFun (n : ℕ) (x : ℤ_[p]) : ℤ_[p] :=
  Ring.inverse x * x * Ring.inverse x ^ n

theorem invPowFun_of_isUnit (n : ℕ) {x : ℤ_[p]} (hx : IsUnit x) :
    invPowFun n x = Ring.inverse x ^ n := by
  rw [invPowFun, Ring.inverse_mul_cancel x hx, one_mul]

theorem invPowFun_of_not_isUnit (n : ℕ) {x : ℤ_[p]} (hx : ¬IsUnit x) :
    invPowFun n x = 0 := by
  rw [invPowFun, Ring.inverse_non_unit x hx, zero_mul, zero_mul]

theorem norm_sub_eq_one_of_isUnit {x y : ℤ_[p]} (hx : IsUnit x) (hy : ¬IsUnit y) : ‖x - y‖ = 1 := by
  rw [PadicInt.isUnit_iff] at hx
  rw [PadicInt.not_isUnit_iff] at hy
  have := PadicInt.norm_add_eq_max_of_ne (q := x) (r := -y)
    (by rw [hx, norm_neg]; exact hy.ne')
  rw [sub_eq_add_neg, this, norm_neg, hx, max_eq_left hy.le]

theorem norm_invPowFun_sub_le (n : ℕ) (x y : ℤ_[p]) :
    ‖invPowFun n x - invPowFun n y‖ ≤ ‖x - y‖ := by
  by_cases hx : IsUnit x <;> by_cases hy : IsUnit y
  · rw [invPowFun_of_isUnit n hx, invPowFun_of_isUnit n hy]
    obtain ⟨c, hc⟩ := sub_dvd_pow_sub_pow (Ring.inverse x) (Ring.inverse y) n
    have e : Ring.inverse x - Ring.inverse y = (x - y) * -(Ring.inverse x * Ring.inverse y) := by
      linear_combination (Ring.inverse y) * Ring.inverse_mul_cancel x hx -
        (Ring.inverse x) * Ring.inverse_mul_cancel y hy
    rw [hc, e, mul_assoc, norm_mul]
    exact mul_le_of_le_one_right (norm_nonneg _) (PadicInt.norm_le_one _)
  · rw [norm_sub_eq_one_of_isUnit hx hy]; exact PadicInt.norm_le_one _
  · rw [norm_sub_rev x y, norm_sub_eq_one_of_isUnit hy hx]; exact PadicInt.norm_le_one _
  · rw [invPowFun_of_not_isUnit n hx, invPowFun_of_not_isUnit n hy]; simp

/-- `x ↦ x^{-n}` on `ℤ_p^×`, extended by zero, as a continuous function. -/
noncomputable def invPow (p : ℕ) [Fact p.Prime] (n : ℕ) : C(ℤ_[p], ℤ_[p]) where
  toFun := invPowFun n
  continuous_toFun := by
    refine (LipschitzWith.of_dist_le_mul (K := 1) fun x y => ?_).continuous
    rw [dist_eq_norm, dist_eq_norm, NNReal.coe_one, one_mul]
    exact norm_invPowFun_sub_le n x y

theorem norm_translate_invPow_sub_le (n m : ℕ) :
    ‖translate (p ^ m) (invPow p n) - invPow p n‖ ≤ (p : ℝ) ^ (-m : ℤ) := by
  refine (ContinuousMap.norm_le _ (zpow_nonneg (Nat.cast_nonneg p) _)).2 fun x => ?_
  refine (norm_invPowFun_sub_le n (x + ((p ^ m : ℕ) : ℤ_[p])) x).trans ?_
  rw [add_sub_cancel_left, Nat.cast_pow, PadicInt.norm_p_pow]

theorem isUnit_natCast_iff (a : ℕ) : IsUnit (a : ℤ_[p]) ↔ ¬p ∣ a := by
  rw [← not_iff_not, not_not, PadicInt.not_isUnit_iff]
  have := PadicInt.norm_int_lt_one_iff_dvd (p := p) (a : ℤ)
  rw [Int.cast_natCast] at this
  rw [this, Int.natCast_dvd_natCast]

theorem coeff_invPow_natCast (n a : ℕ) :
    coeff p R (invPow p n a) = if p ∣ a then 0 else algebraMap ℚ_[p] R ((a : ℚ_[p]) ^ n)⁻¹ := by
  change coeff p R (invPowFun n (a : ℤ_[p])) = _
  split_ifs with h
  · rw [invPowFun_of_not_isUnit n (by rw [isUnit_natCast_iff, not_not]; exact h), map_zero]
  · have hu : IsUnit (a : ℤ_[p]) := (isUnit_natCast_iff a).2 h
    rw [invPowFun_of_isUnit n hu, coeff, RingHom.comp_apply]
    congr 1
    have h1 := congrArg (algebraMap ℤ_[p] ℚ_[p]) (Ring.inverse_mul_cancel _ hu)
    rw [map_mul, map_natCast, map_one] at h1
    rw [map_pow, eq_inv_of_mul_eq_one_left h1, inv_pow]

theorem norm_inv_natCast_le {a : ℕ} (ha : a ≠ 0) : ‖((a : ℚ_[p]))⁻¹‖ ≤ a := by
  have h0 : (a : ℚ_[p]) ≠ 0 := by exact_mod_cast ha
  rw [norm_inv, Padic.norm_eq_zpow_neg_valuation h0, Padic.valuation_natCast, zpow_neg, inv_inv,
    zpow_natCast]
  exact_mod_cast Nat.le_of_dvd (Nat.pos_of_ne_zero ha) pow_padicValNat_dvd

end MathlibExt.PadicPolylog
