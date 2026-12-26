/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AirySaddle.BumpDef

set_option autoImplicit false

/-!
# The Airy integral at the saddle point: `rayFn_bump`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

theorem rayFn_bump (k : ℕ) {l : ℝ} (hl : 0 < l) {w : ℝ} (hw : -(√2 * l ^ 3) < w) :
    rayFn rayDir k (-(I * (l ^ 2 : ℝ))) (-l ^ 4) (w / l + √2 * l ^ 2) = l ^ (2 * k) * exp (-(I * (2 / 3 * l ^ 6 : ℝ))) * bump k l w := by
  have l0 : (l : ℂ) ≠ 0 := by exact_mod_cast hl.ne'
  have t : -(I * ((l ^ 2 : ℝ) : ℂ)) + rayDir * ((w / l + √2 * l ^ 2 : ℝ) : ℂ) = l ^ 2 * (1 + rayDir * w / l ^ 3) := by
    push_cast
    field_simp
    linear_combination (l : ℂ) ^ 3 * dir_eq
  rw [rayFn_def, bump_def, if_pos hw, t, mul_pow, ← pow_mul, wave]
  have e : I * ((l ^ 2 * (1 + rayDir * w / l ^ 3)) ^ 3 / 3 + ((-l ^ 4 : ℝ) : ℂ) * (l ^ 2 * (1 + rayDir * w / l ^ 3))) =
      -(I * (2 / 3 * l ^ 6 : ℝ)) + (-((w : ℂ) ^ 2) - rayDir * w ^ 3 / (3 * l ^ 3)) := by
    push_cast
    field_simp
    linear_combination (3 * (w : ℂ) ^ 2 * I * l ^ 3 + I * rayDir * w ^ 3) * dir_sq + (3 * (w : ℂ) ^ 2 * l ^ 3 + rayDir * w ^ 3) * I_sq
  rw [e, exp_add]; ring

end

end QOU.TaylorWoodward.AiryIntegral
