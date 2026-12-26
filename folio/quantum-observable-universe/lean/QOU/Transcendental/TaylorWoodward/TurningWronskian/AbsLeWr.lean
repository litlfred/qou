/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningWronskian.GronwallBack

set_option autoImplicit false

/-!
# Stability by the Wronskian: `abs_le_wr`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate

noncomputable section

/-- the Wronskian of two consecutive pairs -/
abbrev wr (u₀ u₁ v₀ v₁ : ℂ) : ℂ := MathlibExt.discreteWronskian u₀ u₁ v₀ v₁

theorem abs_le_wr {u ω M : ℝ} {W v c : ℂ} (hω : 0 < ω) (hW : ω ≤ ‖W‖) (hv : ‖v‖ ≤ M) (h : (u : ℂ) * W = conj v * c - v * conj c) :
    |u| ≤ 2 * M * ‖c‖ / ω := by
  rw [le_div_iff₀ hω]
  have e := congrArg norm h
  rw [norm_mul, norm_real, Real.norm_eq_abs] at e
  have t := norm_sub_le (conj v * c) (v * conj c)
  rw [norm_mul, norm_mul, RCLike.norm_conj, RCLike.norm_conj, ← e] at t
  have := mul_le_mul_of_nonneg_right hv (norm_nonneg c)
  have := mul_le_mul_of_nonneg_left hW (abs_nonneg u)
  linarith

end

end QOU.TaylorWoodward.TurningPoint
