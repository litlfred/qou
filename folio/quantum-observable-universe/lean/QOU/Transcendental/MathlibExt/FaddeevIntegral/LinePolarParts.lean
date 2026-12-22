/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import QOU.Transcendental.MathlibExt.FaddeevIntegral.AxisDefs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.IntegrableOnLine
import QOU.Transcendental.MathlibExt.FaddeevIntegral.LineNeZero
import QOU.Transcendental.MathlibExt.FaddeevIntegral.TendstoLineInv

/-!
# Faddeev's integral on the axis

Archimedean step: T3 `line_polar_parts`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

/-- the three polar parts have zero integral along the line -/
theorem line_polar_parts {c : ℝ} (hc : 0 < c) (m β : ℂ) :
    Integrable (fun t : ℝ => ((((t : ℂ) + c * I) ^ 3)⁻¹ + m * (((t : ℂ) + c * I) ^ 2)⁻¹
      + β * (((t : ℂ) + c * I)⁻¹ - ((t : ℂ) + c * I + I)⁻¹))) ∧
    ∫ t : ℝ, ((((t : ℂ) + c * I) ^ 3)⁻¹ + m * (((t : ℂ) + c * I) ^ 2)⁻¹
      + β * (((t : ℂ) + c * I)⁻¹ - ((t : ℂ) + c * I + I)⁻¹)) = 0 := by
  have h0 := line_ne_zero hc
  have h1 : ∀ t : ℝ, (t : ℂ) + c * I + I ≠ 0 := fun t h => by
    have := congrArg im h; simp at this; linarith
  have hcl : Continuous fun t : ℝ => (t : ℂ) + c * I := by fun_prop
  have c1 : Continuous fun t : ℝ => ((t : ℂ) + c * I)⁻¹ := hcl.inv₀ h0
  have c2 : Continuous fun t : ℝ => ((t : ℂ) + c * I + I)⁻¹ := (hcl.add continuous_const).inv₀ h1
  have n1 : ∀ t : ℝ, ‖((t : ℂ) + c * I)⁻¹‖ ≤ c⁻¹ := fun t => by
    rw [norm_inv]; refine inv_anti₀ hc ?_
    have := abs_im_le_norm ((t : ℂ) + c * I); simp at this; exact (le_abs_self c).trans this
  have n2 : ∀ t : ℝ, ‖((t : ℂ) + c * I + I)⁻¹‖ ≤ ‖((t : ℂ) + c * I)⁻¹‖ := fun t => by
    rw [norm_inv, norm_inv]; refine inv_anti₀ (norm_pos_iff.2 (h0 t)) ?_
    rw [← sq_le_sq₀ (norm_nonneg _) (norm_nonneg _), ← normSq_eq_norm_sq, ← normSq_eq_norm_sq]
    simp [normSq_apply]; nlinarith
  have i3 : Integrable fun t : ℝ => (((t : ℂ) + c * I) ^ 3)⁻¹ :=
    integrable_on_line hc (K := c⁻¹) ((hcl.pow 3).inv₀ fun t => pow_ne_zero _ (h0 t)) fun t => by
      rw [← inv_pow, norm_pow, pow_succ', ]; gcongr; exact n1 t
  have i2 : Integrable fun t : ℝ => (((t : ℂ) + c * I) ^ 2)⁻¹ :=
    integrable_on_line hc (K := 1) ((hcl.pow 2).inv₀ fun t => pow_ne_zero _ (h0 t)) fun t => by
      rw [← inv_pow, norm_pow, one_mul]
  have i1 : Integrable fun t : ℝ => ((t : ℂ) + c * I)⁻¹ - ((t : ℂ) + c * I + I)⁻¹ :=
    integrable_on_line hc (K := 1) (c1.sub c2) fun t => by
      have : ((t : ℂ) + c * I)⁻¹ - ((t : ℂ) + c * I + I)⁻¹ = I * (((t : ℂ) + c * I)⁻¹ * ((t : ℂ) + c * I + I)⁻¹) := by
        have a := h0 t; have b := h1 t
        generalize (t : ℂ) + c * I = s at a b ⊢; field_simp; ring
      rw [this, norm_mul, norm_I, one_mul, one_mul, norm_mul, sq]; gcongr; exact n2 t
  have at1 : Tendsto (fun t : ℝ => |t|) atTop atTop := tendsto_abs_atTop_atTop
  have at2 : Tendsto (fun t : ℝ => |t|) atBot atTop := tendsto_abs_atBot_atTop
  have hd : ∀ t : ℝ, HasDerivAt (fun t : ℝ => (t : ℂ) + c * I) 1 t := fun t =>
    (hasDerivAt_id t).ofReal_comp.add_const _
  have hdi : ∀ t : ℝ, HasDerivAt (fun t : ℝ => ((t : ℂ) + c * I)⁻¹) (-1 / ((t : ℂ) + c * I) ^ 2) t := fun t => by
    have h := (hasDerivAt_inv (h0 t)).comp t (hd t)
    exact h.congr_deriv (by rw [mul_one, neg_div, one_div])
  have z3 : ∫ t : ℝ, (((t : ℂ) + c * I) ^ 3)⁻¹ = 0 := by
    have h := integral_of_hasDerivAt_of_tendsto (f := fun t : ℝ => -(1 / 2) * (((t : ℂ) + c * I)⁻¹) ^ 2)
      (m := 0) (n := 0) (fun t => by
        have := ((hdi t).fun_pow 2).const_mul (-(1 / 2 : ℂ))
        refine this.congr_deriv ?_
        have a := h0 t; simp; generalize (t : ℂ) + c * I = s at a ⊢; field_simp) i3
      (by simpa using ((tendsto_line_inv c at2).pow 2).const_mul (-(1 / 2 : ℂ)))
      (by simpa using ((tendsto_line_inv c at1).pow 2).const_mul (-(1 / 2 : ℂ)))
    simpa using h
  have z2 : ∫ t : ℝ, (((t : ℂ) + c * I) ^ 2)⁻¹ = 0 := by
    have h := integral_of_hasDerivAt_of_tendsto (f := fun t : ℝ => -(((t : ℂ) + c * I)⁻¹))
      (m := 0) (n := 0) (fun t => by
        have := (hdi t).fun_neg
        refine this.congr_deriv ?_
        have a := h0 t; generalize (t : ℂ) + c * I = s at a ⊢; field_simp) i2
      (by simpa using (tendsto_line_inv c at2).neg) (by simpa using (tendsto_line_inv c at1).neg)
    simpa using h
  have z1 : ∫ t : ℝ, (((t : ℂ) + c * I)⁻¹ - ((t : ℂ) + c * I + I)⁻¹) = 0 := by
    have hq : ∀ t : ℝ, ((t : ℂ) + c * I) / ((t : ℂ) + c * I + I) = 1 - I * ((t : ℂ) + (c + 1 : ℝ) * I)⁻¹ := fun t => by
      have b := h1 t
      have e : (t : ℂ) + (c + 1 : ℝ) * I = (t : ℂ) + c * I + I := by push_cast; ring
      rw [e]; generalize (t : ℂ) + c * I = s at b ⊢; field_simp; ring
    have hlim : ∀ l : Filter ℝ, Tendsto (fun t : ℝ => |t|) l atTop →
        Tendsto (fun t : ℝ => log (((t : ℂ) + c * I) / ((t : ℂ) + c * I + I))) l (𝓝 0) := by
      intro l hl
      have h := ((tendsto_line_inv (c + 1) hl).const_mul I).const_sub 1
      simp only [mul_zero, sub_zero] at h
      have h2 := (continuousAt_clog (by simp : (1:ℂ) ∈ slitPlane)).tendsto.comp h
      rw [log_one] at h2
      exact h2.congr fun t => by simp only [Function.comp, hq]
    have h := integral_of_hasDerivAt_of_tendsto
      (f := fun t : ℝ => log (((t : ℂ) + c * I) / ((t : ℂ) + c * I + I)))
      (m := 0) (n := 0) (fun t => by
        have hs : ((t : ℂ) + c * I) / ((t : ℂ) + c * I + I) ∈ slitPlane := by
          left
          rw [hq, sub_re, one_re, sub_pos]
          refine (re_le_norm _).trans_lt ?_
          rw [norm_mul, norm_I, one_mul, norm_inv]
          refine inv_lt_one_of_one_lt₀ ?_
          have := abs_im_le_norm ((t : ℂ) + (c + 1 : ℝ) * I); simp at this
          have h2 := le_abs_self (c + 1); push_cast; linarith
        have := (HasDerivAt.fun_div (c := fun t : ℝ => (t : ℂ) + c * I) (d := fun t : ℝ => (t : ℂ) + c * I + I)
          (hd t) ((hd t).add_const I) (h1 t)).clog_real hs
        refine this.congr_deriv ?_
        have a := h0 t; have b := h1 t
        generalize (t : ℂ) + c * I = s at a b ⊢; field_simp) i1
      (hlim _ at2) (hlim _ at1)
    simpa using h
  refine ⟨(i3.add (i2.const_mul m)).add (i1.const_mul β), ?_⟩
  rw [integral_add (f := fun t : ℝ => (((t : ℂ) + c * I) ^ 3)⁻¹ + m * (((t : ℂ) + c * I) ^ 2)⁻¹)
    (i3.add (i2.const_mul m)) (i1.const_mul β), integral_add i3 (i2.const_mul m),
    integral_const_mul, integral_const_mul, z1, z2, z3]
  simp

end Complex.Faddeev
