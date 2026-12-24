/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.MeasureTheory.Measure.Haar.NormedSpace
import MathlibExt.HorizontalLineSubNeZero
import QOU.Transcendental.MathlibExt.LineResidue.IntegrableInvSubInv

/-!
# Residues along horizontal lines

Archimedean step: T3 `integral_inv_sub_inv_below`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace Complex.LineResidue

/-- both poles below the line -/
theorem integral_inv_sub_inv_below {a b : ℂ} {y : ℝ} (ha : a.im < y) (hb : b.im < y) :
    ∫ x : ℝ, (((x : ℂ) + y * I - a)⁻¹ - ((x : ℂ) + y * I - b)⁻¹) = 0 := by
  -- through the logarithm of each factor divided by `I`
  have hs : ∀ c : ℂ, c.im < y → ∀ x : ℝ, ((x : ℂ) + y * I - c) / I ∈ slitPlane := fun c hc x => by
    left; rw [div_I]; simp; linarith
  have hd : ∀ c : ℂ, c.im < y → ∀ x : ℝ, HasDerivAt (fun x : ℝ => log (((x : ℂ) + y * I - c) / I)) (((x : ℂ) + y * I - c)⁻¹) x := by
    intro c hc x
    have h1 : HasDerivAt (fun x : ℝ => ((x : ℂ) + y * I - c) / I) (1 / I) x :=
      (((hasDerivAt_id x).ofReal_comp.add_const _).sub_const _).div_const I
    refine (h1.clog_real (hs c hc x)).congr_deriv ?_
    have := line_sub_ne hc.ne x
    field_simp
  have hlim : ∀ l : Filter ℝ, Tendsto (fun t : ℝ => |t|) l atTop →
      Tendsto (fun x : ℝ => log (((x : ℂ) + y * I - a) / I) - log (((x : ℂ) + y * I - b) / I)) l (𝓝 0) := by
    intro l hl
    have key : ∀ x : ℝ, log (((x : ℂ) + y * I - a) / I) - log (((x : ℂ) + y * I - b) / I)
        = log (1 + (b - a) * ((x : ℂ) + y * I - b)⁻¹) := by
      intro x
      have na := hs a ha x; have nb := hs b hb x
      have n0 := line_sub_ne hb.ne x
      have e : 1 + (b - a) * ((x : ℂ) + y * I - b)⁻¹ = (((x : ℂ) + y * I - a) / I) / (((x : ℂ) + y * I - b) / I) := by
        field_simp; ring
      have ra : 0 < (((x : ℂ) + y * I - a) / I).re := by rw [div_I]; simp; linarith
      have rb : 0 < (((x : ℂ) + y * I - b) / I).re := by rw [div_I]; simp; linarith
      have aa := abs_arg_lt_pi_div_two_iff.2 (Or.inl ra)
      have ab := abs_arg_lt_pi_div_two_iff.2 (Or.inl rb)
      rw [abs_lt] at aa ab
      rw [e, ← exp_log (slitPlane_ne_zero na), ← exp_log (slitPlane_ne_zero nb), ← exp_sub, log_exp, log_exp, log_exp]
      all_goals simp only [sub_im, log_im]
      all_goals linarith [Real.pi_pos]
    simp_rw [key]
    have h2 : Tendsto (fun x : ℝ => ((x : ℂ) + y * I - b)⁻¹) l (𝓝 0) := by
      refine tendsto_inv₀_cobounded.comp (tendsto_norm_atTop_iff_cobounded.1
        (tendsto_atTop_mono (fun t => ?_) (tendsto_atTop_add_const_right _ (-|b.re|) hl)))
      have h2 := abs_re_le_norm ((t : ℂ) + y * I - b)
      have h3 := abs_sub_abs_le_abs_sub t b.re
      simp at h2; linarith
    have h3 := (h2.const_mul (b - a)).const_add 1
    rw [mul_zero, add_zero] at h3
    have h4 := (continuousAt_clog one_mem_slitPlane).tendsto.comp h3
    rwa [log_one] at h4
  have h := integral_of_hasDerivAt_of_tendsto (fun x => (hd a ha x).sub (hd b hb x)) (integrable_inv_sub_inv ha.ne hb.ne)
    (hlim _ tendsto_abs_atBot_atTop) (hlim _ tendsto_abs_atTop_atTop)
  rw [h, sub_zero]

end Complex.LineResidue
