/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AirySaddle.NormDir

set_option autoImplicit false

/-!
# The Airy integral at the saddle point: `bump_def`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

/-- the integrand after the substitution `t = l ^ 2 + rayDir w / l` -/
@[irreducible] def bump (k : ℕ) (l w : ℝ) : ℂ :=
  if -(√2 * l ^ 3) < w then (1 + rayDir * w / l ^ 3) ^ k * exp (-((w : ℂ) ^ 2) - rayDir * w ^ 3 / (3 * l ^ 3)) else 0

theorem bump_def (k : ℕ) (l w : ℝ) : bump k l w =
    if -(√2 * l ^ 3) < w then (1 + rayDir * w / l ^ 3) ^ k * exp (-((w : ℂ) ^ 2) - rayDir * w ^ 3 / (3 * l ^ 3)) else 0 := by unfold bump; rfl

end

end QOU.TaylorWoodward.AiryIntegral
