/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Basic

/-!
# DeTurck–Gluck on `S³` and `H³`: the kernel at the diameter of `S³`

Archimedean step: T3 `deriv_kernel_sphere_pi`
-/

namespace QOU.FluidDynamics.DeTurckGluck

open MeasureTheory Real Set Filter

/-- At the diameter of `S³` the kernel, with the value `0/0 = 0`, is not continuous, so `deriv`
is `0` there. -/
theorem deriv_kernel_sphere_pi : deriv (kernel .sphere) π = 0 := by
  refine deriv_zero_of_not_differentiableAt fun hd => ?_
  have h0 : kernel .sphere π = 0 := by simp [kernel]
  have hc := hd.continuousAt
  have hpos : 0 < 1 / (4 * π ^ 2) := by positivity
  have h1 : ∀ᶠ α in nhds π, -(1 / (4 * π ^ 2)) < kernel .sphere α :=
    hc.eventually (lt_mem_nhds (by rw [h0]; linarith))
  have h2 : ∀ᶠ α in nhdsWithin π (Iio π), α ∈ Ioo 0 π :=
    Ioo_mem_nhdsLT pi_pos
  obtain ⟨α, hα, hm⟩ := ((h1.filter_mono nhdsWithin_le_nhds).and h2).exists
  have hs : 0 < sin α := sin_pos_of_mem_Ioo hm
  have hsb : sin α ≤ π - α := by rw [← sin_pi_sub]; exact sin_le (sub_pos.mpr hm.2).le
  simp only [kernel] at hα
  rw [lt_div_iff₀ hs] at hα
  nlinarith

end QOU.FluidDynamics.DeTurckGluck
