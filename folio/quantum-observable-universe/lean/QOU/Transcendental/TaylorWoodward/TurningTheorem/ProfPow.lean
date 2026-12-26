/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningTheorem.OscPrimeDeriv

set_option autoImplicit false

/-!
# The value at a turning point: `prof_pow`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology AiryIntegral

noncomputable section

theorem prof_pow {s : ℝ} (hs : 0 < s) : prof (s ^ 4) = (s : ℂ)⁻¹ * exp (-(I * (2 / 3 * s ^ 6 : ℝ))) ∧
    prof' (s ^ 4) = (-(1 / 4) * ((s : ℂ)⁻¹) ^ 5 - I * s) * exp (-(I * (2 / 3 * s ^ 6 : ℝ))) := by
  have p : ∀ q : ℝ, (s ^ 4) ^ q = s ^ (4 * q) := fun q => by rw [← Real.rpow_natCast, ← Real.rpow_mul hs.le]; norm_num
  have e1 : (s ^ 4) ^ (3 / 2 : ℝ) = s ^ 6 := by rw [p, ← Real.rpow_natCast]; norm_num
  have e2 : (s ^ 4) ^ (-(1 / 4) : ℝ) = s⁻¹ := by rw [p, ← Real.rpow_neg_one]; norm_num
  have e3 : (s ^ 4) ^ (-(5 / 4) : ℝ) = s⁻¹ ^ 5 := by
    rw [p, ← Real.rpow_neg_one, ← Real.rpow_natCast, ← Real.rpow_mul hs.le]; norm_num
  have e4 : √(s ^ 4) = s ^ 2 := by rw [show s ^ 4 = (s ^ 2) ^ 2 by ring, Real.sqrt_sq (by positivity)]
  have s0 : (s : ℂ) ≠ 0 := ofReal_ne_zero.2 hs.ne'
  constructor
  · rw [prof, e1, e2, ofReal_inv]
  · rw [prof', e1, e2, e3, e4]
    congr 1
    push_cast
    field_simp

end

end QOU.TaylorWoodward.TurningPoint
