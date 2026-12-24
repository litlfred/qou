/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevContour.Shift

/-!
# The shift equations of the reciprocal

Archimedean step: T3 `recip_step`
-/

set_option autoImplicit false

open Set Filter Topology

namespace Complex.Faddeev

variable {b c w : ℂ}

theorem gauss_ne_zero (b w : ℂ) : gauss b w ≠ 0 := exp_ne_zero _

theorem gauss_step (hb : b ≠ 0) (hc : c = b ∨ c = b⁻¹) : gauss b (w + c) = -expMul c w * gauss b w := by
  unfold gauss expMul
  rw [← neg_one_mul, ← exp_pi_mul_I, ← exp_add, ← exp_add]
  refine exp_eq_exp_iff_exists_int.2 ⟨-1, ?_⟩
  rcases hc with rfl | rfl <;> push_cast <;> field_simp <;> ring

theorem analyticAt_recip (hb : 0 < b.re) (hw : ¬ Pole b (b + b⁻¹ - w)) :
    AnalyticAt ℂ (fun p : ℂ × ℂ => recip p.2 p.1) (w, b) := by
  have hb0 := ne_zero_of_re_pos hb
  have hi : AnalyticAt ℂ (fun p : ℂ × ℂ => p.2⁻¹) (w, b) := analyticAt_snd.inv hb0
  have h1 : AnalyticAt ℂ (fun p : ℂ × ℂ => (p.2 + p.2⁻¹ - p.1, p.2)) (w, b) :=
    ((analyticAt_snd.add hi).sub analyticAt_fst).prod analyticAt_snd
  have h2 : AnalyticAt ℂ (fun p : ℂ × ℂ => gauss p.2 p.1) (w, b) := by
    unfold gauss
    exact (analyticAt_const.mul (((analyticAt_fst.pow 2).sub ((analyticAt_snd.add hi).mul analyticAt_fst)).add
      ((((analyticAt_snd.pow 2).add (hi.pow 2)).add analyticAt_const).div analyticAt_const (by norm_num)))).cexp
  exact ((analyticAt_extension' hb hw).comp_of_eq h1 rfl).div h2 (gauss_ne_zero _ _)

theorem analyticAt_recip_left (hb : 0 < b.re) (hw : ¬ Pole b (b + b⁻¹ - w)) : AnalyticAt ℂ (recip b) w :=
  AnalyticAt.comp' (g := fun p : ℂ × ℂ => recip p.2 p.1) (f := fun v => (v, b)) (analyticAt_recip hb hw) (by fun_prop)

theorem extension_mul_recip (hb : 0 < b.re) (h : ¬ Pole b w) (h' : ¬ Pole b (b + b⁻¹ - w)) :
    extension b w * recip b w = 1 := by
  have hb0 := ne_zero_of_re_pos hb
  rw [recip, ← mul_div_assoc, extension_mul_extension hb ((not_pole_iff hb0).1 h) ((not_pole_iff hb0).1 h'),
    div_self (gauss_ne_zero _ _)]

/-- **The shift equations of the reciprocal**: `1/E(w) = (1 - e^{2πi c w}) / E(w + c)`. -/
theorem recip_step (hb : 0 < b.re) (hc : c = b ∨ c = b⁻¹) (hw : ¬ Pole b (b + b⁻¹ - (w + c))) :
    recip b w = (1 - expMul c w) * recip b (w + c) := by
  have hb0 := ne_zero_of_re_pos hb
  have h := extension_step hb hc hw
  rw [show b + b⁻¹ - (w + c) + c = b + b⁻¹ - w by ring] at h
  have h2 : expMul c (b + b⁻¹ - (w + c)) = (expMul c w)⁻¹ := by
    have : ∀ u : ℂ, u * c = 1 → expMul c (u - w) = (expMul c w)⁻¹ := fun u hu => by
      unfold expMul
      rw [← exp_neg, show (u - w) * (2 * Real.pi * I * c) = -(w * (2 * Real.pi * I * c)) + 2 * Real.pi * I * (u * c) by ring,
        hu, mul_one, exp_add, exp_two_pi_mul_I, mul_one]
    rcases hc with rfl | rfl
    · rw [← this c⁻¹ (inv_mul_cancel₀ hb0)]; congr 1; ring
    · rw [← this b (mul_inv_cancel₀ hb0)]; congr 1; ring
  have hx : expMul c w ≠ 0 := exp_ne_zero _
  have hg := gauss_ne_zero b w
  rw [recip, recip, h, h2, gauss_step hb0 hc]
  field_simp
  ring

end Complex.Faddeev
