/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

/-!
# DeTurck–Gluck on `S³` and `H³`: the derivative of the kernel decreases with the distance

Archimedean step: T3 `kernelDeriv_antitoneOn`
-/

namespace QOU.FluidDynamics.DeTurckGluck

open MeasureTheory Real Set Filter

/-- `φ'` is decreasing in the distance. -/
theorem kernelDeriv_antitoneOn (g : Geometry) : AntitoneOn (kernelDeriv g) (distances g) := by
  cases g with
  | sphere =>
    have hd : ∀ α ∈ Ioo 0 π, HasDerivAt (kernelDeriv .sphere)
        ((4 * π ^ 2)⁻¹ * (-((π - α) * (1 + cos α ^ 2) + 2 * sin α * cos α) / sin α ^ 3)) α := by
      intro α hα
      have hs : sin α ≠ 0 := (sin_pos_of_mem_Ioo hα).ne'
      have h := (((hasDerivAt_sin α).add (((hasDerivAt_id α).const_sub π).mul
        (hasDerivAt_cos α))).div ((hasDerivAt_sin α).pow 2) (pow_ne_zero 2 hs)).const_mul
          (4 * π ^ 2)⁻¹
      refine h.congr_deriv ?_
      simp only [id, Pi.add_apply, Pi.mul_apply, Pi.pow_apply, Nat.cast_ofNat]
      congr 1
      have hc : cos α ^ 2 = 1 - sin α ^ 2 := by linarith [sin_sq_add_cos_sq α]
      field_simp
      ring_nf
      simp only [hc]
      ring
    refine antitoneOn_of_deriv_nonpos (convex_Ioo 0 π)
      (fun α hα => (hd α hα).continuousAt.continuousWithinAt) ?_ ?_
    · change DifferentiableOn ℝ _ (interior (Ioo 0 π))
      rw [interior_Ioo]
      exact fun α hα => (hd α hα).differentiableAt.differentiableWithinAt
    · change ∀ α ∈ interior (Ioo 0 π), _
      rw [interior_Ioo]
      intro α hα
      rw [(hd α hα).deriv]
      have hs : 0 < sin α := sin_pos_of_mem_Ioo hα
      have hb : 0 < π - α := sub_pos.mpr hα.2
      have hsb : sin α ≤ π - α := by rw [← sin_pi_sub]; exact sin_le hb.le
      refine mul_nonpos_of_nonneg_of_nonpos (by positivity) (div_nonpos_of_nonpos_of_nonneg ?_
        (by positivity))
      have h1 : 0 ≤ (π - α - sin α) * (1 + cos α ^ 2) :=
        mul_nonneg (by linarith) (by positivity)
      nlinarith [mul_nonneg hs.le (sq_nonneg (1 + cos α))]
  | hyperbolic =>
    intro a ha b hb hab
    have hsa : 0 < sinh a := sinh_pos_iff.mpr ha
    have hsb : 0 < sinh b := sinh_pos_iff.mpr hb
    have hs : sinh a ≤ sinh b := sinh_le_sinh.mpr hab
    have hc : cosh a ≤ cosh b := cosh_le_cosh.mpr (by
      rwa [abs_of_pos ha, abs_of_pos hb])
    have ha2 := cosh_sq a
    have hb2 := cosh_sq b
    have hca := one_le_cosh a
    simp only [kernelDeriv]
    refine mul_le_mul_of_nonneg_left ?_ (by positivity)
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    have e1 : sinh a ^ 2 = cosh a ^ 2 - 1 := by linarith
    have e2 : sinh b ^ 2 = cosh b ^ 2 - 1 := by linarith
    rw [e1, e2]
    nlinarith [mul_nonneg (sub_nonneg.mpr hc) (by positivity : 0 ≤ cosh a * cosh b + 1)]

end QOU.FluidDynamics.DeTurckGluck
