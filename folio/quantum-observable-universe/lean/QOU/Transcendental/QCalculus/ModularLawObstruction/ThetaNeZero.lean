import Mathlib.NumberTheory.ModularForms.JacobiTheta.OneVariable
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# The theta function at `i`

Archimedean step: T3 jacobiTheta_I_ne_zero
-/

namespace QOU.Transcendental.QCalculus.ModularLaw

open Complex Filter Topology

theorem jacobiTheta_I_ne_zero : jacobiTheta I ≠ 0 := by
  intro h0
  have h1 := norm_jacobiTheta_sub_one_le (τ := I) (by simp)
  rw [h0, zero_sub, norm_neg, norm_one, I_im, mul_one] at h1
  have h2 : Real.exp (-Real.pi) < 1 / 4 := by
    rw [Real.exp_neg, inv_lt_comm₀ (Real.exp_pos _) (by norm_num)]
    have := Real.add_one_le_exp Real.pi
    have := Real.pi_gt_three
    norm_num; linarith
  have h3 : 0 < 1 - Real.exp (-Real.pi) := by linarith
  rw [div_mul_eq_mul_div, le_div_iff₀ h3] at h1
  linarith

end QOU.Transcendental.QCalculus.ModularLaw
