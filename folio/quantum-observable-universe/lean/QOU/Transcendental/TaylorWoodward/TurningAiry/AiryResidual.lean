/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningAiry.AiryStep

set_option autoImplicit false

/-!
# Comparison in the Airy window: `airy_residual`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate

noncomputable section

variable {C c e K M R δ w t : ℝ} {a : ℝ → ℝ}

/-- the residual of a solution of Airy's equation in the window at the turning point -/
theorem airy_residual {f g : ℝ → ℝ} (hf : ∀ x, HasDerivAt f (g x) x) (hg : ∀ x, HasDerivAt g (-x * f x) x) (M0 : 0 ≤ M) (R1 : 1 ≤ R)
    (bf : ∀ x, |x| ≤ R → |f x| ≤ M) (bg : ∀ x, |x| ≤ R → |g x| ≤ M) {x b : ℝ} (δ0 : 0 < δ) (δ1 : δ ≤ 1) (hx : |x| + δ ≤ R) (B0 : 0 ≤ C)
    (hb : |b - (1 - δ ^ 2 * x / 2)| ≤ C * (δ ^ 2 * x) ^ 2) :
    |f (x + δ) + f (x - δ) - 2 * b * f x| ≤ (4 * M * R + 2 * C * R ^ 2 * M) * δ ^ 3 := by
  have p := airy_step hf hg M0 R1 bf bg (x := x) (h := δ) (by rwa [abs_of_pos δ0])
  have m := airy_step hf hg M0 R1 bf bg (x := x) (h := -δ) (by rwa [abs_neg, abs_of_pos δ0])
  rw [abs_neg] at m
  rw [abs_of_pos δ0] at p m
  have xR : |x| ≤ R := by linarith
  have q : |2 * (b - (1 - δ ^ 2 * x / 2)) * f x| ≤ 2 * C * R ^ 2 * M * δ ^ 3 := by
    rw [abs_mul, abs_mul, abs_two]
    have x2 : x ^ 2 ≤ R ^ 2 := by rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) xR 2
    have d4 : δ ^ 4 ≤ δ ^ 3 := pow_le_pow_of_le_one δ0.le δ1 (by norm_num)
    have : C * (δ ^ 2 * x) ^ 2 ≤ C * R ^ 2 * δ ^ 3 := by
      calc _ = C * (δ ^ 4 * x ^ 2) := by ring
        _ ≤ C * (δ ^ 3 * R ^ 2) := mul_le_mul_of_nonneg_left (mul_le_mul d4 x2 (sq_nonneg _) (by positivity)) B0
        _ = _ := by ring
    have := mul_le_mul (hb.trans this) (bf x xR) (abs_nonneg _) (by positivity)
    linarith
  have e : f (x + δ) + f (x - δ) - 2 * b * f x = (f (x + δ) - f x - δ * g x - δ ^ 2 / 2 * (-x * f x)) +
      (f (x + -δ) - f x - -δ * g x - (-δ) ^ 2 / 2 * (-x * f x)) - 2 * (b - (1 - δ ^ 2 * x / 2)) * f x := by
    rw [← sub_eq_add_neg]; ring
  rw [e]
  refine (abs_sub _ _).trans ((add_le_add_right (abs_add_le _ _) _).trans ?_)
  linarith

end

end QOU.TaylorWoodward.TurningPoint
