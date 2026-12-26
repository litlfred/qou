/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AiryRayIntegral.HasDerivAtRayIntBase

set_option autoImplicit false

/-!
# The Airy integral along a ray: `wave_neg_I`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

variable {b : ℂ}

/-- on the negative imaginary axis the wave is real -/
theorem wave_neg_I (z s : ℝ) : wave z (-(I * s)) = (Real.exp (z * s - s ^ 3 / 3) : ℝ) := by
  rw [wave, ofReal_exp]
  congr 1
  push_cast
  linear_combination (-(z : ℂ) * s - s ^ 3 / 3 * (I ^ 2 - 1)) * I_sq

end

end QOU.TaylorWoodward.AiryIntegral
