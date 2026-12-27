/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.Complex.Trigonometric

/-!
# The second Taylor polynomial of `e^{ix}`

Archimedean step: T3 `norm_exp_sub_taylor_two`

`|e^{ix} − 1 − ix + x²/2| ≤ |x|³/6` for real `x`, by three applications of the mean value
inequality along `t ↦ e^{itx}`, `t ∈ [0, 1]`.
-/

set_option autoImplicit false

namespace MathlibExt

open Set Complex

/-- `|e^{ix} − 1 − ix + x²/2| ≤ |x|³/6`. -/
theorem norm_exp_sub_taylor_two (x : ℝ) :
    ‖exp (x * I) - 1 - x * I + (x : ℂ) ^ 2 / 2‖ ≤ |x| ^ 3 / 6 := by
  have key : ∀ (f f' : ℝ → ℂ) (B B' : ℝ → ℝ), f 0 = 0 → B 0 = 0 →
      (∀ t, HasDerivAt f (f' t) t) → (∀ t, HasDerivAt B (B' t) t) →
      (∀ t, 0 ≤ t → ‖f' t‖ ≤ B' t) → ∀ t, 0 ≤ t → ‖f t‖ ≤ B t := by
    intro f f' B B' h0 hB0 hf hB hb t ht
    refine image_norm_le_of_norm_deriv_right_le_deriv_boundary (a := 0) (b := t)
      (fun u _ => (hf u).continuousAt.continuousWithinAt) (fun u _ => (hf u).hasDerivWithinAt)
      (by rw [h0, hB0, norm_zero]) hB (fun u hu => hb u hu.1) ⟨ht, le_rfl⟩
  have hx : ‖(x : ℂ) * I‖ = |x| := by
    rw [norm_mul, norm_I, mul_one, norm_real, Real.norm_eq_abs]
  have hl : ∀ t : ℝ, HasDerivAt (fun u : ℝ => (u : ℂ) * (x * I)) (x * I) t := fun t => by
    simpa using (hasDerivAt_id t).ofReal_comp.mul_const ((x : ℂ) * I)
  have he : ∀ t : ℝ, ‖exp ((t : ℂ) * (x * I))‖ = 1 := fun t => by
    rw [← mul_assoc, ← ofReal_mul, norm_exp_ofReal_mul_I]
  have h0 := key (fun t => exp ((t : ℂ) * (x * I)) - 1)
    (fun t => exp ((t : ℂ) * (x * I)) * (x * I)) (fun t => t * |x|) (fun _ => |x|) (by simp)
    (by simp) (fun t => ((hl t).cexp).sub_const 1)
    (fun t => by simpa using (hasDerivAt_id t).mul_const |x|)
    (fun t _ => by rw [norm_mul, he, one_mul, hx])
  have h1 := key (fun t => exp ((t : ℂ) * (x * I)) - 1 - t * (x * I))
    (fun t => (exp ((t : ℂ) * (x * I)) - 1) * (x * I)) (fun t => t ^ 2 / 2 * |x| ^ 2)
    (fun t => t * |x| ^ 2) (by simp) (by simp)
    (fun t => ((((hl t).cexp).sub_const 1).sub (hl t)).congr_deriv (by ring))
    (fun t => ((((hasDerivAt_id t).pow 2).div_const 2).mul_const (|x| ^ 2)).congr_deriv
      (by simp))
    (fun t ht => by
      rw [norm_mul, hx]
      exact (mul_le_mul_of_nonneg_right (h0 t ht) (abs_nonneg x)).trans (le_of_eq (by ring)))
  have h2 := key (fun t => exp ((t : ℂ) * (x * I)) - 1 - t * (x * I) - (t * (x * I)) ^ 2 / 2)
    (fun t => (exp ((t : ℂ) * (x * I)) - 1 - t * (x * I)) * (x * I))
    (fun t => t ^ 3 / 6 * |x| ^ 3) (fun t => t ^ 2 / 2 * |x| ^ 3) (by simp) (by simp)
    (fun t => ((((hl t).cexp).sub_const 1).sub (hl t)).sub (((hl t).pow 2).div_const 2)
      |>.congr_deriv (by push_cast; ring))
    (fun t => ((((hasDerivAt_id t).pow 3).div_const 6).mul_const (|x| ^ 3)).congr_deriv
      (by simp only [id]; push_cast; ring))
    (fun t ht => by
      rw [norm_mul, hx]
      exact (mul_le_mul_of_nonneg_right (h1 t ht) (abs_nonneg x)).trans (le_of_eq (by ring)))
  have h : ‖exp ((1 : ℝ) * (x * I)) - 1 - (1 : ℝ) * (x * I) - ((1 : ℝ) * (x * I)) ^ 2 / 2‖ ≤
      1 ^ 3 / 6 * |x| ^ 3 := h2 1 zero_le_one
  have e : exp ((1 : ℝ) * (x * I)) - 1 - (1 : ℝ) * (x * I) - ((1 : ℝ) * (x * I)) ^ 2 / 2 =
      exp (x * I) - 1 - x * I + (x : ℂ) ^ 2 / 2 := by
    rw [ofReal_one, one_mul, mul_pow, I_sq]; ring
  rw [e] at h
  refine h.trans (le_of_eq (by ring))

end MathlibExt
