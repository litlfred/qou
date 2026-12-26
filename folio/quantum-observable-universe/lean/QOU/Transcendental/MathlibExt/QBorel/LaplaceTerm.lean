/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import MathlibExt.QBorel.ThetaExponents
import QOU.Transcendental.MathlibExt.QBorel.Defs
import QOU.Transcendental.MathlibExt.QBorel.InverseProduct
import QOU.Transcendental.MathlibExt.QBorel.PhiSummable
import QOU.Transcendental.MathlibExt.QBorel.ThetaShift

/-!
# One term of the q-Laplace sum

Archimedean step: T2 laplaceTerm_eq (Euler's series for the infinite product).
-/

set_option autoImplicit false

namespace MathlibExt.QBorel

open Filter Topology Finset MathlibExt.QEulerSeries QOU.Core.QGammaTower QOU.Core.QRothe
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm)

open QOU.Core.QPochhammerThetaTerm in
/-- The term `n` of the q-Laplace sum on the spiral `λ q^ℤ`, as a sum over the even and the odd powers. -/
theorem laplaceTerm_eq {q l x : ℂ} (hq0 : q ≠ 0) (hq : ‖q‖ < 1) (hl : l ≠ 0) (hx : x ≠ 0)
    (h : ∀ n : ℤ, l ≠ q ^ n) (n : ℤ)
    (h0 : Summable fun m : ℕ => jacobiThetaTerm (l ^ 2 * (q ^ 3)⁻¹ * x⁻¹) (q ^ 2) (n - m)
        * phiTerm (q ^ 2) q (q ^ 2 / x) m)
    (h1 : Summable fun m : ℕ => jacobiThetaTerm (l ^ 2 * (q ^ 4)⁻¹ * x⁻¹) (q ^ 2) (n - m)
        * (-1 * q ^ 2 * l⁻¹ * (1 - q)⁻¹ * phiTerm (q ^ 2) (q ^ 3) (q ^ 3 / x) m)) :
    (pochInf q (l * q ^ n / q))⁻¹ / theta q (l * q ^ n / x)
      = pochInf q q / (theta q (-l / q) * theta q (l / x))
        * (∑' m : ℕ, jacobiThetaTerm (l ^ 2 * (q ^ 3)⁻¹ * x⁻¹) (q ^ 2) (n - m)
            * phiTerm (q ^ 2) q (q ^ 2 / x) m
          + ∑' m : ℕ, jacobiThetaTerm (l ^ 2 * (q ^ 4)⁻¹ * x⁻¹) (q ^ 2) (n - m)
            * (-1 * q ^ 2 * l⁻¹ * (1 - q)⁻¹ * phiTerm (q ^ 2) (q ^ 3) (q ^ 3 / x) m)) := by
  -- the even power `2 m` of the Euler series in the term `n`
  have even_term : ∀ m : ℕ, q ^ tri (n - 1) * q ^ tri (n - 1) * (-1 * l * q⁻¹) ^ n * (l * x⁻¹) ^ n
        * eulerTerm q (q ^ 2 * l⁻¹ * (q ^ n)⁻¹) (2 * m)
      = jacobiThetaTerm (l ^ 2 * (q ^ 3)⁻¹ * x⁻¹) (q ^ 2) (n - m)
        * phiTerm (q ^ 2) q (q ^ 2 / x) m := by
    intro m
    have h := congrArg Units.val (even_monomial (Units.mk0 q hq0) (Units.mk0 l hl) (Units.mk0 x hx) n m)
    simp only [Units.val_mul, Units.val_zpow_eq_zpow_val, Units.val_inv_eq_inv_val, Units.val_mk0,
      Units.val_neg, Units.val_one] at h
    have h' : q ^ tri (n - 1) * q ^ tri (n - 1) * (-1 * l * q⁻¹) ^ n * (l * x⁻¹) ^ n
          * ((-1) ^ (2 * m) * q ^ QOU.Core.QRothe.tri (2 * m) * (q ^ 2 * l⁻¹ * (q ^ n)⁻¹) ^ (2 * m))
        = (-1) ^ (n - m) * (q ^ 2) ^ tri (n - m) * (l ^ 2 * (q ^ 3)⁻¹ * x⁻¹) ^ (n - m)
          * ((-1) ^ m * (q ^ 2) ^ QOU.Core.QRothe.tri m * (q ^ 2 * x⁻¹) ^ m) := by
      exact_mod_cast h
    rw [eulerTerm, Ring.inverse_eq_inv', qPoch_two_mul, phiTerm, jacobiThetaTerm, ← mul_assoc, h']
    simp only [div_eq_mul_inv, mul_inv]
    ring
  -- the odd power `2 m + 1`
  have odd_term : ∀ m : ℕ, q ^ tri (n - 1) * q ^ tri (n - 1) * (-1 * l * q⁻¹) ^ n * (l * x⁻¹) ^ n
        * eulerTerm q (q ^ 2 * l⁻¹ * (q ^ n)⁻¹) (2 * m + 1)
      = jacobiThetaTerm (l ^ 2 * (q ^ 4)⁻¹ * x⁻¹) (q ^ 2) (n - m)
        * (-1 * q ^ 2 * l⁻¹ * (1 - q)⁻¹ * phiTerm (q ^ 2) (q ^ 3) (q ^ 3 / x) m) := by
    intro m
    have h := congrArg Units.val (odd_monomial (Units.mk0 q hq0) (Units.mk0 l hl) (Units.mk0 x hx) n m)
    simp only [Units.val_mul, Units.val_zpow_eq_zpow_val, Units.val_inv_eq_inv_val, Units.val_mk0,
      Units.val_neg, Units.val_one] at h
    have h' : q ^ tri (n - 1) * q ^ tri (n - 1) * (-1 * l * q⁻¹) ^ n * (l * x⁻¹) ^ n
          * ((-1) ^ (2 * m + 1) * q ^ QOU.Core.QRothe.tri (2 * m + 1)
            * (q ^ 2 * l⁻¹ * (q ^ n)⁻¹) ^ (2 * m + 1))
        = (-1) ^ (n - m) * (q ^ 2) ^ tri (n - m) * (l ^ 2 * (q ^ 4)⁻¹ * x⁻¹) ^ (n - m)
          * (-1 * q ^ 2 * l⁻¹ * ((-1) ^ m * (q ^ 2) ^ QOU.Core.QRothe.tri m * (q ^ 3 * x⁻¹) ^ m)) := by
      exact_mod_cast h
    rw [eulerTerm, Ring.inverse_eq_inv', qPoch_two_mul_add_one, phiTerm, jacobiThetaTerm, ← mul_assoc, h']
    simp only [div_eq_mul_inv, mul_inv]
    ring
  have hn := zpow_ne_zero n hq0
  have hz : l * q ^ n / q ≠ 0 := div_ne_zero (mul_ne_zero hl hn) hq0
  have hz' : ∀ k : ℤ, l * q ^ n / q ≠ q ^ k := fun k hk => by
    refine h (k + 1 - n) ?_
    rw [div_eq_iff hq0, ← zpow_add_one₀ hq0] at hk
    rw [zpow_sub₀ hq0, eq_div_iff hn, hk]
  have e1 : theta q (-(l * q ^ n / q)) = theta q (-l / q) / (q ^ tri (n - 1) * (-l / q) ^ n) := by
    rw [← theta_zpow_mul hq0 hq (div_ne_zero (neg_ne_zero.mpr hl) hq0)]
    congr 1; ring
  have e2 : theta q (l * q ^ n / x) = theta q (l / x) / (q ^ tri (n - 1) * (l / x) ^ n) := by
    rw [← theta_zpow_mul hq0 hq (div_ne_zero hl hx)]
    congr 1; ring
  have e3 : q / (l * q ^ n / q) = q ^ 2 * l⁻¹ * (q ^ n)⁻¹ := by
    field_simp
  simp only [← even_term, ← odd_term] at h0 h1 ⊢
  have hG : q ^ tri (n - 1) * q ^ tri (n - 1) * (-1 * l * q⁻¹) ^ n * (l * x⁻¹) ^ n ≠ 0 :=
    mul_ne_zero (mul_ne_zero (mul_ne_zero (zpow_ne_zero _ hq0) (zpow_ne_zero _ hq0))
      (zpow_ne_zero _ (mul_ne_zero (mul_ne_zero (neg_ne_zero.mpr one_ne_zero) hl) (inv_ne_zero hq0))))
      (zpow_ne_zero _ (mul_ne_zero hl (inv_ne_zero hx)))
  rw [tsum_mul_left, tsum_mul_left, ← mul_add,
    tsum_even_add_odd ((summable_mul_left_iff hG).mp h0) ((summable_mul_left_iff hG).mp h1),
    ← pochInf_eq_tsum_eulerTerm hq, inv_pochInf_eq hq0 hq hz hz', e1, e2, e3,
    show -1 * l * q⁻¹ = -l / q by ring, show l * x⁻¹ = l / x from rfl]
  simp only [div_eq_mul_inv, mul_inv, inv_inv]
  ring

end MathlibExt.QBorel
