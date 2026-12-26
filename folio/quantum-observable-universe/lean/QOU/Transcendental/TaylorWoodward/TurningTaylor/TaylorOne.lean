/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningTaylor.DistLeOfMem

set_option autoImplicit false

/-!
# Taylor bounds with a small step: `taylor_one`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set

noncomputable section

/-- Taylor's formula of first order -/
theorem taylor_one {f f' f'' : ℝ → ℝ} {s t E : ℝ} (hE : 0 ≤ E) (hf : ∀ x ∈ uIcc s (s + t), HasDerivAt f (f' x) x)
    (hf' : ∀ x ∈ uIcc s (s + t), HasDerivAt f' (f'' x) x) (b : ∀ x ∈ uIcc s (s + t), |f'' x| ≤ E) : |f (s + t) - f s - t * f' s| ≤ E * t ^ 2 := by
  have sub : ∀ x ∈ uIcc s (s + t), uIcc s (s + (x - s)) ⊆ uIcc s (s + t) := fun x hx => by
    rw [add_sub_cancel]; exact uIcc_subset_uIcc left_mem_uIcc hx
  have h := sub_le_of_deriv (f := fun x => f x - (x - s) * f' s) (f' := fun x => f' x - f' s) (s := s) (t := t) (E := E * |t|)
    (fun x hx => by simpa [Function.comp_def, Pi.mul_def, Pi.add_def, Pi.sub_def, Pi.neg_def, Pi.smul_def] using (hf x hx).sub (((hasDerivAt_id x).sub_const s).mul_const (f' s))) (fun x hx => by
      have := sub_le_of_deriv (s := s) (t := x - s) (fun y hy => hf' y (sub x hx hy)) (fun y hy => b y (sub x hx hy))
      rw [add_sub_cancel] at this
      exact this.trans (mul_le_mul_of_nonneg_left (dist_le_of_mem hx) hE))
  simp only [add_sub_cancel_left, sub_self, zero_mul, sub_zero] at h
  rw [show f (s + t) - f s - t * f' s = f (s + t) - t * f' s - f s by ring]
  refine h.trans (le_of_eq ?_)
  rw [mul_assoc, abs_mul_abs_self]; ring

end

end QOU.TaylorWoodward.TurningPoint
