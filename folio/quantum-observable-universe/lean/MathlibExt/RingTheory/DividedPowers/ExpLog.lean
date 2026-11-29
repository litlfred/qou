/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.RingTheory.DividedPowers.Basic
import Mathlib.RingTheory.PowerSeries.Derivative
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Divided-power exponential and logarithm over a commutative ring

Let `A` be a commutative ring with a divided-power structure `hI` on an ideal `I`, and let
`a, h ∈ I`. Mathlib's `hI.exp a = Σ γ_n(a) Xⁿ` is the series `exp(aX)`. This file proves,
with no factorial inverted:

* `exp_mul_exp_neg`: `exp(a) · exp(−a) = 1`;
* `coeff_oneSubExpNeg`: `1 − exp(−a) = Σ_{n ≥ 1} (−1)^{n+1} γ_n(a) Xⁿ`;
* `mul_oneSubExpNeg_sq_eq_iff`: `M (1 − q⁻¹)² = V ↔ M (q − 1)² = V q²` for `q = exp a`;
* `derivative_exp`: `d/dX exp(aX) = a · exp(aX)`;
* `pdLog_ode`: the series `pdLog h = Σ_{n ≥ 1} (n−1)! γ_n(h) Xⁿ` satisfies
  `(1 − hX) · d/dX pdLog h = h`, the differential equation of `−log(1 − hX)`.

Over a `ℚ`-algebra these two differential equations, with constant terms `1` and `0`,
identify the series as `exp(aX)` and `−log(1 − hX)`.

-- Ref: [berthelot1974] Berthelot, Cohomologie cristalline des schémas de caractéristique p > 0, LNM 407, Springer (1974)
-/

set_option autoImplicit false

namespace MathlibExt.DividedPowersExpLog

open PowerSeries Nat

variable {A : Type*} [CommRing A] {I : Ideal A} (hI : DividedPowers I)

/-- `exp 0 = 1`. -/
theorem exp_zero : hI.exp 0 = 1 := by
  ext n
  by_cases h : n = 0
  · subst h; simp [DividedPowers.exp, hI.dpow_zero I.zero_mem]
  · simp [DividedPowers.exp, coeff_one, h, hI.dpow_eval_zero h]

/-- `exp(a) · exp(−a) = 1`: the divided-power exponential is a unit. -/
theorem exp_mul_exp_neg {a : A} (ha : a ∈ I) : hI.exp a * hI.exp (-a) = 1 := by
  rw [← hI.exp_add ha (I.neg_mem ha), add_neg_cancel, exp_zero]

/-- `γ_n(−a) = (−1)^n γ_n(a)`. -/
theorem dpow_neg {n : ℕ} {a : A} (ha : a ∈ I) :
    hI.dpow n (-a) = (-1) ^ n * hI.dpow n a := by
  rw [← neg_one_mul, hI.dpow_mul ha]

/-- `1 − exp(−a)`, the series `1 − q⁻¹` for `q = exp a`. -/
noncomputable def oneSubExpNeg (a : A) : PowerSeries A := 1 - hI.exp (-a)

/-- `1 − exp(−a) = Σ_{n ≥ 1} (−1)^{n+1} γ_n(a) Xⁿ`: no factorial is inverted. -/
theorem coeff_oneSubExpNeg {a : A} (ha : a ∈ I) (n : ℕ) :
    coeff n (oneSubExpNeg hI a) = if n = 0 then 0 else (-1) ^ (n + 1) * hI.dpow n a := by
  by_cases h : n = 0
  · subst h; simp [oneSubExpNeg, DividedPowers.exp, hI.dpow_zero (I.neg_mem ha)]
  · simp only [oneSubExpNeg, map_sub, coeff_one, h, if_false, DividedPowers.exp, coeff_mk,
      dpow_neg hI ha, zero_sub, pow_succ]
    ring

/-- `exp(a) · (1 − exp(−a)) = exp(a) − 1`. -/
theorem exp_mul_oneSubExpNeg {a : A} (ha : a ∈ I) : hI.exp a * oneSubExpNeg hI a = hI.exp a - 1 := by
  rw [oneSubExpNeg, mul_sub, mul_one, exp_mul_exp_neg hI ha]

/-- Clearing `1 − q⁻¹`: `M (1 − q⁻¹)² = V ↔ M (q − 1)² = V q²`, with `q = exp a` a unit. -/
theorem mul_oneSubExpNeg_sq_eq_iff {a : A} (ha : a ∈ I) (V M : A) :
    C M * oneSubExpNeg hI a ^ 2 = C V ↔ C M * (hI.exp a - 1) ^ 2 = C V * hI.exp a ^ 2 := by
  have hu : IsUnit (hI.exp a ^ 2) :=
    (isUnit_of_mul_eq_one _ _ (exp_mul_exp_neg hI ha)).pow 2
  have key : (hI.exp a - 1) ^ 2 = hI.exp a ^ 2 * oneSubExpNeg hI a ^ 2 := by
    rw [← exp_mul_oneSubExpNeg hI ha]; ring
  rw [key]
  constructor
  · intro h; rw [← h]; ring
  · intro h; apply hu.mul_left_cancel; linear_combination h

/-! ## The ODEs that identify `exp(aX)` and `−log(1 − hX)` over `A`

Over a commutative ring nothing is divided by `n!`.  The two series below are
characterised by their formal derivatives; over a ℚ-algebra these ODEs (with
constant term 1, resp. 0) determine them as `exp(aX)` and `−log(1 − hX)`. -/

open scoped PowerSeries

/-- `d/dX exp(aX) = a · exp(aX)`. -/
theorem derivative_exp {a : A} (ha : a ∈ I) : d⁄dX A (hI.exp a) = C a * hI.exp a := by
  ext n
  have h := hI.mul_dpow (m := 1) (n := n) ha
  rw [hI.dpow_one ha, Nat.choose_one_right, add_comm 1 n] at h
  simp only [coeff_derivative, coeff_C_mul, DividedPowers.exp, coeff_mk, h]
  push_cast; ring

/-- The divided-power logarithm `Σ_{n ≥ 1} (n−1)! γ_n(h) Xⁿ`, i.e. `−log(1 − hX)`.
All coefficients lie in `A`. -/
noncomputable def pdLog (h : A) : PowerSeries A :=
  mk fun n => match n with
    | 0 => 0
    | k + 1 => (k ! : A) * hI.dpow (k + 1) h

/-- `d/dX pdLog(h) = Σ h^{m+1} Xᵐ`. -/
theorem derivative_pdLog {h : A} (hh : h ∈ I) :
    d⁄dX A (pdLog hI h) = mk fun m => h ^ (m + 1) := by
  ext m
  rw [coeff_derivative, coeff_mk, ← hI.factorial_mul_dpow_eq_pow hh]
  simp only [pdLog, coeff_mk, Nat.factorial_succ]
  push_cast; ring

/-- `(1 − hX) · Σ h^{m+1} Xᵐ = h`. -/
theorem one_sub_mul_geom (h : A) :
    (1 - C h * X) * (mk fun m => h ^ (m + 1)) = C h := by
  ext n
  rw [sub_mul, one_mul, mul_assoc, map_sub, coeff_C_mul, coeff_mk, coeff_C]
  cases n with
  | zero => rw [coeff_zero_X_mul, if_pos rfl]; ring
  | succ k => rw [coeff_succ_X_mul, coeff_mk, if_neg (Nat.succ_ne_zero k)]; ring

/-- The ODE of `−log(1 − hX)`: `(1 − hX) · d/dX pdLog(h) = h`, over any commutative ring. -/
theorem pdLog_ode {h : A} (hh : h ∈ I) :
    (1 - C h * X) * d⁄dX A (pdLog hI h) = C h := by
  rw [derivative_pdLog hI hh, one_sub_mul_geom]

end MathlibExt.DividedPowersExpLog
