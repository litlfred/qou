/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningTheorem.ConTendsto

set_option autoImplicit false

/-!
# The value at a turning point: `osc_airy`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology AiryIntegral

noncomputable section

theorem osc_airy : Airy osc osc' (-(2 * I * Real.pi)) where
  d0 := osc_deriv
  d1 := osc'_deriv
  w x := by
    rw [wronskian_const osc_deriv osc'_deriv con_tendsto.1 con_tendsto.2 x, map_mul, conj_ofReal]
    have : ((√Real.pi : ℝ) : ℂ) * (√Real.pi : ℝ) = Real.pi := by rw [← ofReal_mul, Real.mul_self_sqrt Real.pi_pos.le]
    have dir_mul_conj : rayDir * conj rayDir = 1 := by rw [mul_conj, normSq_eq_norm_sq, norm_dir]; norm_num
    linear_combination -(2 * I) * (Real.pi * dir_mul_conj + rayDir * conj rayDir * this)
  hω := by simp [Real.pi_ne_zero]

end

end QOU.TaylorWoodward.TurningPoint
