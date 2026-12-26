/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AiryRayIntegral.ContinuousWave

set_option autoImplicit false

/-!
# The Airy integral along a ray: `continuous_rayFn`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

theorem continuous_rayFn (b : ℂ) (k : ℕ) (a : ℂ) (z : ℝ) : Continuous (rayFn b k a z) := by
  have l : Continuous fun v : ℝ => a + b * (v : ℂ) := by fun_prop
  exact ((l.pow k).mul ((continuous_wave z).comp l)).congr fun v => (rayFn_def b k a z v).symm

end

end QOU.TaylorWoodward.AiryIntegral
