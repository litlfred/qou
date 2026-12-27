/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import BraidKnotOctonion.RozanskyOhtsuki.Basic
import MathlibExt.GaussianComparison.Layer

/-!
# The Gaussian integral of an odd power of a colour

`toX` is the substitution `h = log (1 + x) / 2`. The moments of the Gaussian integral that occur in
the loop series are the values of the functional `momF` on odd powers of `2 X + 1 / f`.
-/

set_option autoImplicit false

namespace BraidKnotOctonion.RozanskyOhtsuki

open Finset PowerSeries MathlibExt MathlibExt.GaussianComparison
open scoped Nat

/-- Substitution of `h = log (1 + x) / 2`. -/
noncomputable def toX (g : ℚ⟦X⟧) : ℚ⟦X⟧ := QuantumDilog.ev halfLog g

theorem toX_add (f g : ℚ⟦X⟧) : toX (f + g) = toX f + toX g := QuantumDilog.ev_add _ _ _

theorem toX_mul (f g : ℚ⟦X⟧) : toX (f * g) = toX f * toX g := QuantumDilog.ev_mul ord_halfLog _ _

theorem toX_one : toX 1 = 1 := QuantumDilog.ev_one _

theorem toX_X : toX X = halfLog := QuantumDilog.ev_X ord_halfLog

theorem toX_pow (g : ℚ⟦X⟧) (n : ℕ) : toX (g ^ n) = toX g ^ n := QuantumDilog.ev_pow ord_halfLog _ _

theorem toX_C (c : ℚ) : toX (C c) = C c := by
  rw [toX, ← Polynomial.coe_C, QuantumDilog.ev_coe ord_halfLog, Polynomial.aeval_C,
    Polynomial.coe_C]; rfl

/-- `toX` as a ring homomorphism. -/
noncomputable def toXHom : ℚ⟦X⟧ →+* ℚ⟦X⟧ where
  toFun := toX
  map_one' := toX_one
  map_mul' := toX_mul
  map_zero' := by have := toX_C 0; simpa using this
  map_add' := toX_add

theorem toXHom_apply (g : ℚ⟦X⟧) : toXHom g = toX g := rfl

theorem lnS_eq : lnS = QuantumDilog.logOneAdd ℚ := by
  ext n
  rw [lnS, QuantumDilog.logOneAdd, coeff_mk]
  cases n with
  | zero => simp
  | succ n =>
    rw [coeff_succ_X_mul, coeff_mk, invSucc_eq]
    simp [div_eq_mul_inv]

variable {E : Type*} [CommRing E] [Algebra ℚ E] [Algebra ℚ⟦X⟧ E] [IsScalarTower ℚ ℚ⟦X⟧ E]

theorem algebraMap_C (c : ℚ) : algebraMap ℚ⟦X⟧ E (C c) = algebraMap ℚ E c :=
  (IsScalarTower.algebraMap_apply ℚ ℚ⟦X⟧ E c).symm

variable {u : E} (hu : u * algebraMap ℚ⟦X⟧ E lnS = 1)

include hu in
theorem two_u_mul : (algebraMap ℚ E 2 * u) * algebraMap ℚ⟦X⟧ E halfLog = 1 := by
  rw [halfLog, map_mul, algebraMap_C, ← lnS_eq]
  have : algebraMap ℚ E 2 * algebraMap ℚ E (1 / 2) = 1 := by rw [← map_mul]; norm_num
  linear_combination (algebraMap ℚ E 2 * algebraMap ℚ E (1 / 2)) * hu + this

theorem two_mul_factorial (r : ℕ) :
    ((2 * r).factorial : ℚ) = 2 ^ r * r.factorial * (2 * r - 1)‼ := by
  cases r with
  | zero => simp
  | succ r =>
    rw [show 2 * (r + 1) = 2 * r + 1 + 1 by ring, Nat.factorial_eq_mul_doubleFactorial,
      show 2 * r + 1 + 1 = 2 * (r + 1) by ring, Nat.doubleFactorial_two_mul,
      show 2 * (r + 1) - 1 = 2 * r + 1 by omega]
    push_cast; ring

include hu in
/-- The Gaussian moments of the odd powers of `2 X + 1 / f`. -/
theorem lin_momF_pow {f : ℤ} (hf : f ≠ 0) (m : ℕ) :
    lin (momF u (-(4 * f : ℚ)⁻¹)) ((2 * Polynomial.X + Polynomial.C (f : ℚ)⁻¹) ^ (2 * m + 1)) *
      algebraMap ℚ⟦X⟧ E halfLog ^ m = algebraMap ℚ⟦X⟧ E (toX (shiftedMoment f m)) := by
  have hf' : (f : ℚ) ≠ 0 := by exact_mod_cast hf
  have h2 := two_u_mul (E := E) hu
  have e1 : (2 * Polynomial.X + Polynomial.C (f : ℚ)⁻¹) ^ (2 * m + 1) =
      ∑ l ∈ range (2 * m + 1 + 1), Polynomial.C
        (2 ^ l * (f : ℚ)⁻¹ ^ (2 * m + 1 - l) * (2 * m + 1).choose l) * Polynomial.X ^ l := by
    rw [add_pow]
    refine sum_congr rfl fun l _ => ?_
    rw [Polynomial.C_mul, Polynomial.C_mul, Polynomial.C_pow, Polynomial.C_pow, mul_pow,
      Polynomial.C_eq_natCast, show (Polynomial.C (2 : ℚ)) = 2 from rfl]
    ring
  have hX : ∀ l, lin (momF u (-(4 * f : ℚ)⁻¹)) (Polynomial.X ^ l) = momF u (-(4 * f : ℚ)⁻¹) l := by
    intro l
    rw [lin, ← Polynomial.monomial_one_right_eq_X_pow, Polynomial.sum_monomial_index _ _ (by simp)]
    simp
  rw [e1, lin_sum]
  simp_rw [lin_C_mul, hX]
  rw [sum_range_even (fun l => algebraMap ℚ E (2 ^ l * (f : ℚ)⁻¹ ^ (2 * m + 1 - l) *
      (2 * m + 1).choose l) * momF u (-(4 * f : ℚ)⁻¹) l)
    (fun l hl => by simp only [momF_odd u _ l hl, mul_zero]),
    show (2 * m + 1) / 2 = m by omega, sum_mul, shiftedMoment, ← toXHom_apply, map_sum, map_sum]
  refine sum_congr rfl fun r hr => ?_
  have hr := mem_range.1 hr
  rw [toXHom_apply, toX_mul, toX_C, toX_pow, toX_X, map_mul (algebraMap ℚ⟦X⟧ E), algebraMap_C,
    map_pow (algebraMap ℚ⟦X⟧ E), momF, if_pos (even_two_mul r), Nat.mul_div_cancel_left r two_pos,
    dpOne_eq, two_mul_factorial]
  have h3 : algebraMap ℚ⟦X⟧ E halfLog ^ m =
      algebraMap ℚ⟦X⟧ E halfLog ^ r * algebraMap ℚ⟦X⟧ E halfLog ^ (m - r) := by
    rw [← pow_add, Nat.add_sub_cancel' (by omega)]
  have h4 : (algebraMap ℚ E 2) ^ r * u ^ r * algebraMap ℚ⟦X⟧ E halfLog ^ r = 1 := by
    rw [← mul_pow, ← mul_pow, h2, one_pow]
  have h5 : (2 ^ (2 * r) * (f : ℚ)⁻¹ ^ (2 * m + 1 - 2 * r) * (2 * m + 1).choose (2 * r)) *
      (2 ^ r * r.factorial * (2 * r - 1)‼ * ((r.factorial : ℕ) : ℚ)⁻¹ * (-(4 * f : ℚ)⁻¹) ^ r) =
      (((2 * m + 1).choose (2 * r) * (2 * r - 1)‼ : ℚ) *
        (-(f : ℚ)⁻¹) ^ r * (f : ℚ)⁻¹ ^ (2 * m + 1 - 2 * r)) * 2 ^ r := by
    have h6 : (r.factorial : ℚ) ≠ 0 := by exact_mod_cast r.factorial_ne_zero
    have h7 : (2 : ℚ) ^ (2 * r) * (-(4 * f : ℚ)⁻¹) ^ r = (-(f : ℚ)⁻¹) ^ r := by
      rw [pow_mul, ← mul_pow, mul_inv]; congr 1; ring
    rw [← h7]
    linear_combination (2 ^ (2 * r) * (f : ℚ)⁻¹ ^ (2 * m + 1 - 2 * r) * (2 * m + 1).choose (2 * r) *
      (2 ^ r * (2 * r - 1)‼ * (-(4 * f : ℚ)⁻¹) ^ r)) * mul_inv_cancel₀ h6
  have h8 := congrArg (algebraMap ℚ E) h5
  rw [map_mul (algebraMap ℚ E) (_ * _) (_ * _ * _), map_mul (algebraMap ℚ E) _ (2 ^ r),
    map_pow (algebraMap ℚ E) 2 r] at h8
  rw [h3]
  linear_combination (u ^ r * algebraMap ℚ⟦X⟧ E halfLog ^ r *
    algebraMap ℚ⟦X⟧ E halfLog ^ (m - r)) * h8 +
    (algebraMap ℚ E (((2 * m + 1).choose (2 * r) * (2 * r - 1)‼ : ℚ) *
      (-(f : ℚ)⁻¹) ^ r * (f : ℚ)⁻¹ ^ (2 * m + 1 - 2 * r)) *
      algebraMap ℚ⟦X⟧ E halfLog ^ (m - r)) * h4

end BraidKnotOctonion.RozanskyOhtsuki
