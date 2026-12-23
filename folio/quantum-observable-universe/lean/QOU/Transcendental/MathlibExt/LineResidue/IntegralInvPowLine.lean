/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.MeasureTheory.Measure.Haar.NormedSpace
import MathlibExt.HorizontalLineSubNeZero
import QOU.Transcendental.MathlibExt.LineResidue.IntegrableOfBound
import QOU.Transcendental.MathlibExt.LineResidue.NormInvSubLe

/-!
# Residues along horizontal lines

Archimedean step: T3 `integral_inv_pow_line`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace Complex.LineResidue

/-- powers `≥ 2` have zero integral on any line missing the pole -/
theorem integral_inv_pow_line {a : ℂ} {y : ℝ} (h : a.im ≠ y) (r : ℕ) :
    Integrable (fun x : ℝ => (((x : ℂ) + y * I - a)⁻¹) ^ (r + 2)) ∧ ∫ x : ℝ, (((x : ℂ) + y * I - a)⁻¹) ^ (r + 2) = 0 := by
  have hne := line_sub_ne h
  have hc : Continuous fun x : ℝ => ((x : ℂ) + y * I - a)⁻¹ := (by fun_prop : Continuous fun x : ℝ => (x : ℂ) + y * I - a).inv₀ hne
  have hi : Integrable (fun x : ℝ => (((x : ℂ) + y * I - a)⁻¹) ^ (r + 2)) := by
    refine integrable_of_bound (C := 4) (X := 2 * |a.re| + 2) (hc.pow _) fun x hx => ?_
    have hx0 : 2 ≤ |x| := by linarith [abs_nonneg a.re]
    have h1 := norm_inv_sub_le (a := a) (s := (x : ℂ) + y * I) (by simp; linarith)
    simp only [add_re, ofReal_re, mul_re, I_re, mul_zero, ofReal_im, I_im, mul_one, sub_self, add_zero] at h1
    have h2 : 2 / |x| ≤ 1 := by rw [div_le_one (by linarith)]; exact hx0
    rw [norm_pow, pow_add]
    calc _ ≤ 1 ^ r * (2 / |x|) ^ 2 := by gcongr; exact h1.trans h2
      _ = 4 / x ^ 2 := by rw [one_pow, one_mul, div_pow, sq_abs]; norm_num
  refine ⟨hi, ?_⟩
  have hd : ∀ x : ℝ, HasDerivAt (fun x : ℝ => (x : ℂ) + y * I - a) 1 x := fun x =>
    ((hasDerivAt_id x).ofReal_comp.add_const _).sub_const _
  have hlim : ∀ l : Filter ℝ, Tendsto (fun t : ℝ => |t|) l atTop → Tendsto (fun x : ℝ => ((x : ℂ) + y * I - a)⁻¹) l (𝓝 0) := by
    intro l hl
    refine tendsto_inv₀_cobounded.comp (tendsto_norm_atTop_iff_cobounded.1
      (tendsto_atTop_mono (fun t => ?_) (tendsto_atTop_add_const_right _ (-|a.re|) hl)))
    have h2 := abs_re_le_norm ((t : ℂ) + y * I - a)
    have h3 := abs_sub_abs_le_abs_sub t a.re
    simp at h2; linarith
  have hr : ((r : ℂ) + 1) ≠ 0 := by exact_mod_cast r.succ_ne_zero
  have h := integral_of_hasDerivAt_of_tendsto (f := fun x : ℝ => -((r : ℂ) + 1)⁻¹ * (((x : ℂ) + y * I - a)⁻¹) ^ (r + 1))
    (m := 0) (n := 0) (fun x => by
      have h1 := (hasDerivAt_inv (hne x)).comp x (hd x)
      have := (h1.pow (r + 1)).const_mul (-((r : ℂ) + 1)⁻¹)
      refine this.congr_deriv ?_
      have hx := hne x
      simp only [Function.comp, mul_one, Nat.add_sub_cancel, Nat.cast_add, Nat.cast_one]
      generalize (x : ℂ) + y * I - a = s at hx ⊢
      rw [pow_add _ r 2]
      field_simp) hi
    (by simpa using ((hlim _ tendsto_abs_atBot_atTop).pow (r + 1)).const_mul (-((r : ℂ) + 1)⁻¹))
    (by simpa using ((hlim _ tendsto_abs_atTop_atTop).pow (r + 1)).const_mul (-((r : ℂ) + 1)⁻¹))
  simpa using h

end Complex.LineResidue
