/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExistsStepsNeZero
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpMulAddInv
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpMulEqOneOfMulEqInt
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpMulInvAdd
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExtensionEq
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExtensionEqZeroOfPole
import QOU.Transcendental.MathlibExt.FaddeevIntegral.HalfPlaneValueAddInv

/-!
# Faddeev's integral: shift equations of the extension

Archimedean step: T3 `extension_add_inv`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {b w : ℂ}

/-- **The shift equation by `1/b`**, wherever its factor does not vanish. -/
theorem extension_add_inv (hb : 0 < b.re) (hf : 1 - expMul b⁻¹ w ≠ 0) :
    extension b (w + b⁻¹) = (1 - expMul b⁻¹ w) * extension b w := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have hr : 0 < b⁻¹.re := by rw [inv_re]; have := normSq_pos.2 hb0; positivity
  by_cases hp : ∃ m n : ℕ, w * b = -(m + n * (b * b))
  · obtain ⟨m, n, h⟩ := hp
    rcases m with _ | m
    · refine absurd ?_ hf
      rw [expMul_eq_one_of_mul_eq_int (k := -(n:ℤ)), sub_self]
      rw [mul_inv_eq_iff_eq_mul₀ hb0]
      apply mul_right_cancel₀ hb0; push_cast; rw [h]; push_cast; ring
    · rw [extension_eq_zero_of_pole hb h, extension_eq_zero_of_pole (m := m) (n := n) hb (by
        rw [add_mul, inv_mul_cancel₀ hb0]; push_cast at h ⊢; linear_combination h), mul_zero]
  · push_neg at hp
    obtain ⟨m, hm, hne⟩ := exists_steps_ne_zero hb hp
    have e : ∀ j : ℕ, w + b⁻¹ + j * b = w + j * b + b⁻¹ := fun j => by ring
    have e2 : ∀ j : ℕ, expMul b⁻¹ (w + j * b) = expMul b⁻¹ w := fun j => by
      induction j with
      | zero => simp
      | succ j ih => rw [← ih, ← expMul_inv_add hb0 (w + j * b)]; congr 1; push_cast; ring
    rw [extension_eq hb (m := m) (by rw [e, add_re]; linarith) (fun j hj => by
      rw [e, expMul_add_inv hb0]; exact hne j hj), extension_eq hb hm hne]
    unfold shiftLeft
    simp only [e, expMul_add_inv hb0, halfPlaneValue_add_inv hb hm, e2, mul_div_assoc]

end Complex.Faddeev
