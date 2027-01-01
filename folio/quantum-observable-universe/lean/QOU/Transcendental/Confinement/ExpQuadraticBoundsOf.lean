import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

set_option autoImplicit false

/-!
# Quadratic bounds for the exponential function, from one value

If `κ ≥ 1/2` and `exp s ≤ 1 + s + κ s²` at one point `s ≥ 0`, then `exp x ≤ 1 + x + κ x²` for every
`x ≤ s`. If `0 < a ≤ 1/2` and `1 - s + a s² ≤ exp (-s)`, then `1 + x + a x² ≤ exp x` for every
`x ≥ -s`.

`(1 + x + κ x²) exp (-x)` has the derivative `x (2 κ - 1 - κ x) exp (-x)`. So on `x ≤ s` it is
smallest at `0`, where it is `1`, or at `s`. The second has the same proof with the signs reversed.

Archimedean step: T2 `exp_quadratic_bounds_of`
-/

namespace QOU.Transcendental.Confinement.ExpQuadraticBounds

open Real Set

theorem exp_quadratic_bounds_of (x : ℝ) :
    (∀ κ s : ℝ, 1 / 2 ≤ κ → exp s ≤ 1 + s + κ * s ^ 2 → x ≤ s → exp x ≤ 1 + x + κ * x ^ 2) ∧
      ∀ a s : ℝ, 0 < a → a ≤ 1 / 2 → 1 + -s + a * (-s) ^ 2 ≤ exp (-s) → -s ≤ x →
        1 + x + a * x ^ 2 ≤ exp x := by
  let p : ℝ → ℝ → ℝ := fun κ x => (1 + x + κ * x ^ 2) * exp (-x)
  have hd : ∀ κ x, HasDerivAt (p κ) (x * (2 * κ - 1 - κ * x) * exp (-x)) x := fun κ x => by
    have h1 : HasDerivAt (fun x : ℝ => 1 + x + κ * x ^ 2) (1 + κ * (2 * x)) x := by
      simpa using ((hasDerivAt_id x).const_add 1).fun_add ((hasDerivAt_pow 2 x).const_mul κ)
    have h2 : HasDerivAt (fun x : ℝ => exp (-x)) (-exp (-x)) x := by
      simpa using (hasDerivAt_neg x).exp
    convert h1.mul h2 using 1; ring
  have hc : ∀ κ, Continuous (p κ) := fun κ => by fun_prop
  have p0 : ∀ κ, p κ 0 = 1 := fun κ => by simp [p]
  have up : ∀ κ x, 1 ≤ p κ x ↔ exp x ≤ 1 + x + κ * x ^ 2 := fun κ x => by
    change 1 ≤ (1 + x + κ * x ^ 2) * exp (-x) ↔ _
    rw [exp_neg, ← div_eq_mul_inv, one_le_div (exp_pos _)]
  have dn : ∀ κ x, p κ x ≤ 1 ↔ 1 + x + κ * x ^ 2 ≤ exp x := fun κ x => by
    change (1 + x + κ * x ^ 2) * exp (-x) ≤ 1 ↔ _
    rw [exp_neg, ← div_eq_mul_inv, div_le_one (exp_pos _)]
  have diff : ∀ κ (S : Set ℝ), DifferentiableOn ℝ (p κ) S := fun κ S y _ =>
    (hd _ y).differentiableAt.differentiableWithinAt
  constructor
  · intro κ s hκ hs hx
    have hκ0 : 0 < κ := by linarith
    set r := (2 * κ - 1) / κ with hr
    have hrκ : κ * r = 2 * κ - 1 := by rw [hr, mul_div_cancel₀ _ hκ0.ne']
    have r0 : 0 ≤ r := div_nonneg (by linarith) hκ0.le
    refine (up κ x).1 ?_
    rcases le_total x 0 with h0 | h0
    · have := antitoneOn_of_deriv_nonpos (convex_Iic (0 : ℝ)) (hc κ).continuousOn
        (diff κ _) (fun y hy => by
          rw [interior_Iic] at hy
          have hy : y < 0 := hy
          rw [(hd _ y).deriv]
          have := mul_nonneg hκ0.le (neg_nonneg.2 hy.le)
          exact mul_nonpos_of_nonpos_of_nonneg
            (mul_nonpos_of_nonpos_of_nonneg hy.le (by linarith)) (exp_pos _).le)
      rw [← p0 κ]; exact this h0 (le_refl (0 : ℝ)) h0
    rcases le_total x r with h1 | h1
    · have := monotoneOn_of_deriv_nonneg (convex_Icc (0 : ℝ) r) (hc κ).continuousOn
        (diff κ _) (fun y hy => by
          rw [interior_Icc] at hy
          rw [(hd _ y).deriv]
          have := mul_le_mul_of_nonneg_left hy.2.le hκ0.le
          exact mul_nonneg (mul_nonneg hy.1.le (by linarith)) (exp_pos _).le)
      rw [← p0 κ]; exact this ⟨le_rfl, r0⟩ ⟨h0, h1⟩ h0
    · have := antitoneOn_of_deriv_nonpos (convex_Ici r) (hc κ).continuousOn
        (diff κ _) (fun y hy => by
          rw [interior_Ici] at hy
          have hy : r < y := hy
          rw [(hd _ y).deriv]
          have := mul_le_mul_of_nonneg_left hy.le hκ0.le
          exact mul_nonpos_of_nonpos_of_nonneg
            (mul_nonpos_of_nonneg_of_nonpos (by linarith) (by linarith)) (exp_pos _).le)
      exact ((up κ s).2 hs).trans (this h1 (h1.trans hx) hx)
  · intro a s ha ha' hs hx
    set r := (2 * a - 1) / a with hr
    have hra : a * r = 2 * a - 1 := by rw [hr, mul_div_cancel₀ _ ha.ne']
    have r0 : r ≤ 0 := div_nonpos_of_nonpos_of_nonneg (by linarith) ha.le
    refine (dn a x).1 ?_
    rcases le_total 0 x with h0 | h0
    · have := antitoneOn_of_deriv_nonpos (convex_Ici (0 : ℝ)) (hc a).continuousOn
        (diff a _) (fun y hy => by
          rw [interior_Ici] at hy
          have hy : 0 < y := hy
          rw [(hd _ y).deriv]
          have := mul_nonneg ha.le hy.le
          exact mul_nonpos_of_nonpos_of_nonneg
            (mul_nonpos_of_nonneg_of_nonpos hy.le (by linarith)) (exp_pos _).le)
      rw [← p0 a]; exact this (le_refl (0 : ℝ)) h0 h0
    rcases le_total r x with h1 | h1
    · have := monotoneOn_of_deriv_nonneg (convex_Icc r 0) (hc a).continuousOn
        (diff a _) (fun y hy => by
          rw [interior_Icc] at hy
          rw [(hd _ y).deriv]
          have := mul_le_mul_of_nonneg_left hy.1.le ha.le
          exact mul_nonneg (mul_nonneg_of_nonpos_of_nonpos hy.2.le (by linarith)) (exp_pos _).le)
      rw [← p0 a]; exact this ⟨h1, h0⟩ ⟨r0, le_rfl⟩ h0
    · have := antitoneOn_of_deriv_nonpos (convex_Iic r) (hc a).continuousOn
        (diff a _) (fun y hy => by
          rw [interior_Iic] at hy
          have hy : y < r := hy
          rw [(hd _ y).deriv]
          have := mul_le_mul_of_nonneg_left hy.le ha.le
          exact mul_nonpos_of_nonpos_of_nonneg
            (mul_nonpos_of_nonpos_of_nonneg (by linarith) (by linarith)) (exp_pos _).le)
      exact (this (hx.trans h1) h1 hx).trans ((dn a (-s)).2 hs)

end QOU.Transcendental.Confinement.ExpQuadraticBounds
