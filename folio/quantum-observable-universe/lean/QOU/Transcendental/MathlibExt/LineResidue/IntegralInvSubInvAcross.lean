/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.MeasureTheory.Measure.Haar.NormedSpace
import MathlibExt.HorizontalLineSubNeZero
import QOU.Transcendental.MathlibExt.LineResidue.IntegrableInvSubInv
import QOU.Transcendental.MathlibExt.LineResidue.IntegralInvSubInvBelow

/-!
# Residues along horizontal lines

Archimedean step: T3 `integral_inv_sub_inv_across`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace Complex.LineResidue

/-- one pole above and one below -/
theorem integral_inv_sub_inv_across {a b : ℂ} {y : ℝ} (ha : y < a.im) (hb : b.im < y) :
    ∫ x : ℝ, (((x : ℂ) + y * I - a)⁻¹ - ((x : ℂ) + y * I - b)⁻¹) = 2 * Real.pi * I := by
  set d := a.im - y with hd
  have hd0 : 0 < d := by linarith
  set a' : ℂ := a - 2 * d * I with ha'
  have ha'i : a'.im < y := by simp [ha', hd]; linarith
  have e : ∀ x : ℝ, ((x : ℂ) + y * I - a)⁻¹ - ((x : ℂ) + y * I - b)⁻¹ =
      (((x : ℂ) + y * I - a)⁻¹ - ((x : ℂ) + y * I - a')⁻¹) + (((x : ℂ) + y * I - a')⁻¹ - ((x : ℂ) + y * I - b)⁻¹) := fun x => by ring
  rw [integral_congr_ae (Eventually.of_forall e), integral_add (integrable_inv_sub_inv ha.ne' ha'i.ne) (integrable_inv_sub_inv ha'i.ne hb.ne),
    integral_inv_sub_inv_below ha'i hb, add_zero]
  have f : ∀ x : ℝ, ((x : ℂ) + y * I - a)⁻¹ - ((x : ℂ) + y * I - a')⁻¹
      = ((2 * I) * d⁻¹) * (((1 + ((x - a.re) / d) ^ 2)⁻¹ : ℝ) : ℂ) := by
    intro x
    have n1 := line_sub_ne ha.ne' x
    have n2 := line_sub_ne ha'i.ne x
    have hdc : (d : ℂ) ≠ 0 := ofReal_ne_zero.2 hd0.ne'
    have h1 : (x : ℂ) + y * I - a = (x - a.re : ℝ) - d * I := by
      apply Complex.ext <;> simp [hd]
    have h2 : (x : ℂ) + y * I - a' = (x - a.re : ℝ) + d * I := by rw [ha', ← sub_add, h1]; ring
    rw [h1] at n1 ⊢; rw [h2] at n2 ⊢
    have h3 : ((x - a.re : ℝ) : ℂ) ^ 2 + (d : ℂ) ^ 2 ≠ 0 := by
      have : 0 < (x - a.re) ^ 2 + d ^ 2 := by positivity
      exact_mod_cast this.ne'
    have h4 : (((1 + ((x - a.re) / d) ^ 2)⁻¹ : ℝ) : ℂ) = d ^ 2 / (((x - a.re : ℝ) : ℂ) ^ 2 + (d : ℂ) ^ 2) := by
      rw [← ofReal_pow, ← ofReal_pow, ← ofReal_add, ← ofReal_div]; congr 1
      have := hd0.ne'
      field_simp; ring
    rw [h4]
    generalize ((x - a.re : ℝ) : ℂ) = t at n1 n2 h3 ⊢
    have h5 : t ^ 2 + (d:ℂ) ^ 2 = (t - d * I) * (t + d * I) := by linear_combination ((d:ℂ) ^ 2) * I_sq
    rw [h5, ofReal_inv]; field_simp; ring
  rw [integral_congr_ae (Eventually.of_forall f), integral_const_mul, integral_complex_ofReal]
  have h6 : ∫ x : ℝ, (1 + ((x - a.re) / d) ^ 2)⁻¹ = d * Real.pi := by
    rw [integral_sub_right_eq_self (fun x : ℝ => (1 + (x / d) ^ 2)⁻¹) a.re,
      Measure.integral_comp_div (fun x : ℝ => (1 + x ^ 2)⁻¹) d, integral_univ_inv_one_add_sq, abs_of_pos hd0, smul_eq_mul]
  rw [h6]; have hdc : (d : ℂ) ≠ 0 := ofReal_ne_zero.2 hd0.ne'
  push_cast; field_simp

end Complex.LineResidue
