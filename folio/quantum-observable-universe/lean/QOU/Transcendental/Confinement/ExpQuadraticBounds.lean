import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

set_option autoImplicit false

/-!
# Two quadratic bounds for the exponential function

`exp x ≤ 1 + x + (27/20) x²` for `x ≤ 12/5`, and `1 + x + (2/5) x² ≤ exp x` for `-3/5 ≤ x`.

For the first, `(1 + x + κ x²) exp (-x)` has the derivative `x (2 κ - 1 - κ x) exp (-x)`. So on
`x ≤ 12/5` it is smallest at `0`, where it is `1`, or at `12/5`, where it is larger. The second has
the same proof with the signs reversed: `(1 + x + (2/5) x²) exp (-x)` has the derivative
`-x (1 + 2 x) / 5 · exp (-x)`.

Archimedean step: T2 `exp_quadratic_bounds`
-/

namespace QOU.Transcendental.Confinement.ExpQuadraticBounds

open Real Set

theorem exp_quadratic_bounds (x : ℝ) :
    (x ≤ 12 / 5 → exp x ≤ 1 + x + 27 / 20 * x ^ 2) ∧
      (-(3 / 5) ≤ x → 1 + x + 2 / 5 * x ^ 2 ≤ exp x) := by
  let p : ℝ → ℝ → ℝ := fun κ x => (1 + x + κ * x ^ 2) * exp (-x)
  have hd : ∀ κ x, HasDerivAt (p κ) (x * (2 * κ - 1 - κ * x) * exp (-x)) x := fun κ x => by
    have h1 : HasDerivAt (fun x : ℝ => 1 + x + κ * x ^ 2) (1 + κ * (2 * x)) x := by
      simpa using ((hasDerivAt_id x).const_add 1).fun_add ((hasDerivAt_pow 2 x).const_mul κ)
    have h2 : HasDerivAt (fun x : ℝ => exp (-x)) (-exp (-x)) x := by
      simpa using (hasDerivAt_neg x).exp
    convert h1.mul h2 using 1; ring
  have hc : ∀ κ, Continuous (p κ) := fun κ => by fun_prop
  have p0 : ∀ κ, p κ 0 = 1 := fun κ => by simp [p]
  have inv : exp (-x) * exp x = 1 := by rw [← exp_add, neg_add_cancel, exp_zero]
  constructor
  · intro hx
    suffices h : 1 ≤ p (27 / 20) x by
      have := mul_le_mul_of_nonneg_right h (exp_pos x).le
      rwa [mul_assoc, inv, one_mul, mul_one] at this
    rcases le_total x 0 with h0 | h0
    · have := antitoneOn_of_deriv_nonpos (convex_Iic (0 : ℝ)) (hc (27 / 20)).continuousOn
        (fun y _ => (hd _ y).differentiableAt.differentiableWithinAt) (fun y hy => by
          rw [interior_Iic] at hy
          rw [(hd _ y).deriv]
          have hy : y < 0 := hy
          exact mul_nonpos_of_nonpos_of_nonneg
            (mul_nonpos_of_nonpos_of_nonneg hy.le (by linarith)) (exp_pos _).le)
      rw [← p0 (27 / 20)]; exact this h0 (le_refl (0 : ℝ)) h0
    rcases le_total x (34 / 27) with h1 | h1
    · have := monotoneOn_of_deriv_nonneg (convex_Icc (0 : ℝ) (34 / 27)) (hc (27 / 20)).continuousOn
        (fun y _ => (hd _ y).differentiableAt.differentiableWithinAt) (fun y hy => by
          rw [interior_Icc] at hy
          rw [(hd _ y).deriv]
          exact mul_nonneg (mul_nonneg hy.1.le (by linarith [hy.2])) (exp_pos _).le)
      rw [← p0 (27 / 20)]; exact this ⟨le_rfl, by norm_num⟩ ⟨h0, h1⟩ h0
    · have := antitoneOn_of_deriv_nonpos (convex_Ici (34 / 27 : ℝ)) (hc (27 / 20)).continuousOn
        (fun y _ => (hd _ y).differentiableAt.differentiableWithinAt) (fun y hy => by
          rw [interior_Ici] at hy
          rw [(hd _ y).deriv]
          have hy : (34 / 27 : ℝ) < y := hy
          exact mul_nonpos_of_nonpos_of_nonneg
            (mul_nonpos_of_nonneg_of_nonpos (by linarith) (by linarith)) (exp_pos _).le)
      refine le_trans ?_ (this h1 (show (34 / 27 : ℝ) ≤ 12 / 5 by norm_num) hx)
      -- the value at `12 / 5`
      have e1 : exp (12 / 5) ≤ 11.17 := by
        have h2 : exp (12 / 5) ^ 5 = exp 1 ^ 12 := by
          rw [← exp_nat_mul, ← exp_nat_mul]; norm_num
        refine le_of_pow_le_pow_left₀ (n := 5) (by norm_num) (by norm_num) ?_
        rw [h2]
        refine (pow_le_pow_left₀ (exp_pos _).le exp_one_lt_d9.le 12).trans (by norm_num)
      change 1 ≤ (1 + 12 / 5 + 27 / 20 * (12 / 5) ^ 2) * exp (-(12 / 5))
      rw [exp_neg, ← div_eq_mul_inv, one_le_div (exp_pos _)]
      refine e1.trans (by norm_num)
  · intro hx
    suffices h : p (2 / 5) x ≤ 1 by
      have := mul_le_mul_of_nonneg_right h (exp_pos x).le
      rwa [mul_assoc, inv, one_mul, mul_one] at this
    rcases le_total 0 x with h0 | h0
    · have := antitoneOn_of_deriv_nonpos (convex_Ici (0 : ℝ)) (hc (2 / 5)).continuousOn
        (fun y _ => (hd _ y).differentiableAt.differentiableWithinAt) (fun y hy => by
          rw [interior_Ici] at hy
          rw [(hd _ y).deriv]
          have hy : 0 < y := hy
          exact mul_nonpos_of_nonpos_of_nonneg
            (mul_nonpos_of_nonneg_of_nonpos hy.le (by linarith)) (exp_pos _).le)
      rw [← p0 (2 / 5)]; exact this (le_refl (0 : ℝ)) h0 h0
    rcases le_total (-(1 / 2)) x with h1 | h1
    · have := monotoneOn_of_deriv_nonneg (convex_Icc (-(1 / 2) : ℝ) 0) (hc (2 / 5)).continuousOn
        (fun y _ => (hd _ y).differentiableAt.differentiableWithinAt) (fun y hy => by
          rw [interior_Icc] at hy
          rw [(hd _ y).deriv]
          exact mul_nonneg (mul_nonneg_of_nonpos_of_nonpos hy.2.le (by linarith [hy.1]))
            (exp_pos _).le)
      rw [← p0 (2 / 5)]; exact this ⟨h1, h0⟩ ⟨by norm_num, le_rfl⟩ h0
    · have := antitoneOn_of_deriv_nonpos (convex_Iic (-(1 / 2) : ℝ)) (hc (2 / 5)).continuousOn
        (fun y _ => (hd _ y).differentiableAt.differentiableWithinAt) (fun y hy => by
          rw [interior_Iic] at hy
          rw [(hd _ y).deriv]
          have hy : y < -(1 / 2) := hy
          exact mul_nonpos_of_nonpos_of_nonneg
            (mul_nonpos_of_nonpos_of_nonneg (by linarith) (by linarith)) (exp_pos _).le)
      refine (this (show (-(3 / 5) : ℝ) ≤ -(1 / 2) by norm_num) h1 hx).trans ?_
      -- the value at `-3 / 5`
      have e1 : exp (3 / 5) ≤ 1.83 := by
        have h2 : exp (3 / 5) ^ 5 = exp 1 ^ 3 := by
          rw [← exp_nat_mul, ← exp_nat_mul]; norm_num
        refine le_of_pow_le_pow_left₀ (n := 5) (by norm_num) (by norm_num) ?_
        rw [h2]
        refine (pow_le_pow_left₀ (exp_pos _).le exp_one_lt_d9.le 3).trans (by norm_num)
      change (1 + -(3 / 5) + 2 / 5 * (-(3 / 5)) ^ 2) * exp (- -(3 / 5)) ≤ 1
      rw [neg_neg]
      nlinarith

end QOU.Transcendental.Confinement.ExpQuadraticBounds
