/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import QOU.Transcendental.TaylorWoodward.AiryRayIntegral

set_option autoImplicit false

/-!
# Turning the ray at the parameter zero

The integral of `exp (-e^(i θ) v^3 / 3)` over the turned ray does not depend on `θ`, and equals `3^(1/3) Γ(4/3)`.
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

/-- the integrand with a rotated cubic -/
@[irreducible] def turn (θ v : ℝ) : ℂ := exp (I * θ / 3) * exp (-(exp (I * θ) * v ^ 3 / 3))

theorem turn_def (θ v : ℝ) : turn θ v = exp (I * θ / 3) * exp (-(exp (I * θ) * v ^ 3 / 3)) := by unfold turn; rfl

end

end QOU.TaylorWoodward.AiryIntegral
