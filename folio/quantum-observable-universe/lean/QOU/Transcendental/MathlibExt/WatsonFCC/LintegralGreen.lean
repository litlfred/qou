/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.WatsonFCC.GreenHalfAngle
import QOU.Transcendental.MathlibExt.WatsonFCC.LintegralCauchy
import QOU.Transcendental.MathlibExt.WatsonFCC.LintegralIooPi

/-!
# `lintegral_green`

Part of the proof of Watson's integral for the face-centred cubic lattice. The overview is in
`QOU/Transcendental/MathlibExt/WatsonFCC.lean`.

Archimedean step: T3 `lintegral_green`
-/

set_option autoImplicit false

namespace MathlibExt.WatsonFCC

open MeasureTheory Real Set ENNReal

/-- The cube integral of the lattice Green function, reduced to a plane integral. -/
theorem lintegral_green :
    ∫⁻ x in Ioo (-π) π, ∫⁻ y in Ioo (-π) π, ∫⁻ z in Ioo (-π) π,
        ENNReal.ofReal (1 / (1 - (cos x * cos y + cos y * cos z + cos x * cos z) / 3))
      = ENNReal.ofReal (6 * π) * ∫⁻ x : ℝ × ℝ, ENNReal.ofReal
          (1 / √((x.1 ^ 2 + x.2 ^ 2 + x.1 ^ 2 * x.2 ^ 2) * (1 + x.1 ^ 2 + x.2 ^ 2))) := by
  have s1 : ∫⁻ x in Ioo (-π) π, ∫⁻ y in Ioo (-π) π, ∫⁻ z in Ioo (-π) π,
        ENNReal.ofReal (1 / (1 - (cos x * cos y + cos y * cos z + cos x * cos z) / 3))
      = ∫⁻ x : ℝ × ℝ, ∫⁻ c : ℝ, ENNReal.ofReal (6 * (1 / ((x.1 ^ 2 + x.2 ^ 2 + x.1 ^ 2 * x.2 ^ 2)
          + (1 + x.1 ^ 2 + x.2 ^ 2) * c ^ 2))) := by
    rw [Measure.volume_eq_prod, lintegral_prod _ (Measurable.aemeasurable (by fun_prop)),
      lintegral_Ioo_pi]
    refine lintegral_congr fun a => ?_
    rw [lintegral_Ioo_pi, ← lintegral_const_mul' _ _ ofReal_ne_top]
    refine lintegral_congr fun b => ?_
    rw [lintegral_Ioo_pi, ← lintegral_const_mul' _ _ ofReal_ne_top,
      ← lintegral_const_mul' _ _ ofReal_ne_top]
    refine lintegral_congr fun c => ?_
    rw [← ENNReal.ofReal_mul (by positivity), ← ENNReal.ofReal_mul (by positivity),
      ← ENNReal.ofReal_mul (by positivity), green_half_angle]
  rw [s1, ← lintegral_const_mul' _ _ ofReal_ne_top]
  haveI : NullSingletonClass (volume : Measure (ℝ × ℝ)) := by
    rw [Measure.volume_eq_prod]; infer_instance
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
  simp_rw [ENNReal.ofReal_mul (show (0 : ℝ) ≤ 6 by norm_num)]
  rw [lintegral_const_mul' _ _ ofReal_ne_top, lintegral_cauchy h h', mul_assoc,
    ← ENNReal.ofReal_mul pi_pos.le, mul_one_div]

end MathlibExt.WatsonFCC
