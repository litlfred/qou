/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AiryRayIntegral.RayFnDef

set_option autoImplicit false

/-!
# The Airy integral along a ray: `continuous_wave`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

/-- the integral of `t ^ k` times the wave along the ray `a + b v` -/
def rayInt (b : ℂ) (k : ℕ) (a : ℂ) (z : ℝ) : ℂ := ∫ v in Ioi (0 : ℝ), rayFn b k a z v

theorem continuous_wave (z : ℝ) : Continuous (wave z) := by unfold wave; fun_prop

end

end QOU.TaylorWoodward.AiryIntegral
