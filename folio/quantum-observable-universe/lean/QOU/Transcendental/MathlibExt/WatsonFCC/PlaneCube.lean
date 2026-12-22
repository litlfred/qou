/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.WatsonFCC.LintegralGaussian
import QOU.Transcendental.MathlibExt.WatsonFCC.LintegralProjective
import QOU.Transcendental.MathlibExt.WatsonFCC.PlaneCubeEqLintegralSpace

/-!
# `plane_cube`

Part of the proof of Watson's integral for the face-centred cubic lattice. The overview is in
`QOU/Transcendental/MathlibExt/WatsonFCC.lean`.

Archimedean step: T3 `plane_cube`
-/

set_option autoImplicit false

namespace MathlibExt.WatsonFCC

open MeasureTheory Real Set ENNReal

/-- The plane integral of `1/|z³ − 1|` as an integral over two real variables. -/
theorem plane_cube :
    ENNReal.ofReal (√3) * ∫⁻ z : ℂ, ENNReal.ofReal (1 / ‖z ^ 3 - 1‖)
      = ∫⁻ x : ℝ × ℝ, ENNReal.ofReal
          (1 / √((x.1 ^ 2 + x.2 ^ 2 + x.1 ^ 2 * x.2 ^ 2) * (1 + x.1 ^ 2 + x.2 ^ 2))) := by
  have hpi := pi_pos
  have key : ENNReal.ofReal (√π ^ 3) * ∫⁻ z : ℂ, ENNReal.ofReal (1 / ‖z ^ 3 - 1‖)
      = ENNReal.ofReal (√π ^ 3 / √3) * ∫⁻ x : ℝ × ℝ, ENNReal.ofReal
          (1 / √((x.1 ^ 2 + x.2 ^ 2 + x.1 ^ 2 * x.2 ^ 2) * (1 + x.1 ^ 2 + x.2 ^ 2))) := by
    rw [plane_cube_eq_lintegral_space, lintegral_projective _ (by fun_prop),
      ← lintegral_const_mul' _ _ ofReal_ne_top]
    have hf : ({0} : Set (ℝ × ℝ))ᶜ ∈ ae (volume : Measure (ℝ × ℝ)) :=
      compl_mem_ae_iff.2 (measure_singleton _)
    refine lintegral_congr_ae ?_
    filter_upwards [hf] with ⟨a, b⟩ hp
    have h : 0 < a ^ 2 + b ^ 2 + a ^ 2 * b ^ 2 := by
      by_contra hc
      have e1 : a = 0 := by nlinarith [sq_nonneg a, sq_nonneg b, sq_nonneg (a * b)]
      have e2 : b = 0 := by nlinarith [sq_nonneg a, sq_nonneg b, sq_nonneg (a * b)]
      exact hp (by simp [e1, e2])
    have h' : 0 < 1 + a ^ 2 + b ^ 2 := by positivity
    dsimp only
    have hz : ({0} : Set ℝ)ᶜ ∈ ae (volume : Measure ℝ) :=
      compl_mem_ae_iff.2 (measure_singleton _)
    have e : ∀ᵐ c : ℝ, ENNReal.ofReal (c ^ 2) * ENNReal.ofReal
          (π / (c ^ 2 + (c * a) ^ 2 + (c * b) ^ 2)
          * exp (-(3 * (c ^ 2 * (c * a) ^ 2 + (c * a) ^ 2 * (c * b) ^ 2 + (c * b) ^ 2 * c ^ 2)
              / (c ^ 2 + (c * a) ^ 2 + (c * b) ^ 2))))
        = ENNReal.ofReal (π / (1 + a ^ 2 + b ^ 2)) * ENNReal.ofReal
          (exp (-(3 * (a ^ 2 + b ^ 2 + a ^ 2 * b ^ 2) / (1 + a ^ 2 + b ^ 2)) * c ^ 2)) := by
      filter_upwards [hz] with c hc
      have hc : c ≠ 0 := hc
      rw [← ENNReal.ofReal_mul (by positivity), ← ENNReal.ofReal_mul (by positivity), ← mul_assoc]
      have e0 : c ^ 2 + (c * a) ^ 2 + (c * b) ^ 2 = c ^ 2 * (1 + a ^ 2 + b ^ 2) := by ring
      rw [e0]
      congr 2
      · field_simp
      · congr 1
        field_simp
        ring
    rw [lintegral_congr_ae e, lintegral_const_mul' _ _ ofReal_ne_top,
      lintegral_gaussian (by positivity), ← ENNReal.ofReal_mul (by positivity),
      ← ENNReal.ofReal_mul (by positivity)]
    congr 1
    have hsp : √π ^ 2 = π := sq_sqrt hpi.le
    have hs1 : √(1 + a ^ 2 + b ^ 2) ^ 2 = 1 + a ^ 2 + b ^ 2 := sq_sqrt h'.le
    rw [show π / (3 * (a ^ 2 + b ^ 2 + a ^ 2 * b ^ 2) / (1 + a ^ 2 + b ^ 2))
        = π * (1 + a ^ 2 + b ^ 2) / (3 * (a ^ 2 + b ^ 2 + a ^ 2 * b ^ 2)) by field_simp,
      sqrt_div (by positivity), sqrt_mul hpi.le, sqrt_mul (by norm_num), sqrt_mul h.le]
    have p1 : 0 < √(1 + a ^ 2 + b ^ 2) := sqrt_pos.2 h'
    have p2 : 0 < √(a ^ 2 + b ^ 2 + a ^ 2 * b ^ 2) := sqrt_pos.2 h
    conv_lhs => rw [← hs1, ← hsp]
    rw [sqrt_sq (sqrt_nonneg _), sqrt_sq (sqrt_nonneg _)]
    field_simp
  have hq : 0 < √π ^ 3 := by positivity
  have h3 : (0 : ℝ) < √3 := by positivity
  have hs : √π ^ 3 = √3 * (√π ^ 3 / √3) := by field_simp
  rw [hs, ENNReal.ofReal_mul h3.le, mul_comm (ENNReal.ofReal √3), mul_assoc] at key
  rw [show √3 * (√π ^ 3 / √3) / √3 = √π ^ 3 / √3 by field_simp] at key
  exact (ENNReal.mul_right_inj (by simpa using by positivity) ofReal_ne_top).1 key

end MathlibExt.WatsonFCC
