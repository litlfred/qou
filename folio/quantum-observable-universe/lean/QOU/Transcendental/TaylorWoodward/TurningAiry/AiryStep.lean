/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningFar

set_option autoImplicit false

/-!
# Comparison in the Airy window

Rescaled Airy functions solve the recurrence near the turning point up to a summable error.
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate

noncomputable section

variable {C c e K M R δ w t : ℝ} {a : ℝ → ℝ}

theorem airy_step {f g : ℝ → ℝ} (hf : ∀ x, HasDerivAt f (g x) x) (hg : ∀ x, HasDerivAt g (-x * f x) x) (M0 : 0 ≤ M) (R1 : 1 ≤ R)
    (bf : ∀ x, |x| ≤ R → |f x| ≤ M) (bg : ∀ x, |x| ≤ R → |g x| ≤ M) {x h : ℝ} (hx : |x| + |h| ≤ R) :
    |f (x + h) - f x - h * g x - h ^ 2 / 2 * (-x * f x)| ≤ 2 * M * R * |h| ^ 3 := by
  refine taylor_two (f' := g) (f'' := fun x => -x * f x) (f3 := fun x => -(1 * f x + x * g x)) (by positivity) (fun x _ => hf x) (fun x _ => hg x) (fun x _ => ?_) (fun y hy => ?_)
  · have := ((hasDerivAt_id x).mul (hf x)).neg
    refine this.congr_of_eventuallyEq (Filter.Eventually.of_forall fun y => ?_)
    simp
  · have d := dist_le_of_mem hy
    have yR : |y| ≤ R := by
      have := abs_add_le (y - x) x
      rw [sub_add_cancel] at this
      linarith
    rw [abs_neg]
    refine (abs_add_le _ _).trans ?_
    rw [abs_mul, abs_mul, abs_one]
    have := mul_le_mul yR (bg y yR) (abs_nonneg _) (by linarith)
    have := bf y yR
    nlinarith

end

end QOU.TaylorWoodward.TurningPoint
