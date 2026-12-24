/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AiryWave

set_option autoImplicit false

/-!
# The Airy integral along a ray

Moments of the Airy integrand along the ray `a + b v`, their derivative in the parameter, and the change of base
point.
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

/-- the integrand on the ray `a + b v` -/
@[irreducible] def rayFn (b : ℂ) (k : ℕ) (a : ℂ) (z v : ℝ) : ℂ := (a + b * (v : ℂ)) ^ k * wave z (a + b * (v : ℂ))

theorem rayFn_def (b : ℂ) (k : ℕ) (a : ℂ) (z v : ℝ) : rayFn b k a z v = (a + b * (v : ℂ)) ^ k * wave z (a + b * (v : ℂ)) := by
  unfold rayFn; rfl

end

end QOU.TaylorWoodward.AiryIntegral
