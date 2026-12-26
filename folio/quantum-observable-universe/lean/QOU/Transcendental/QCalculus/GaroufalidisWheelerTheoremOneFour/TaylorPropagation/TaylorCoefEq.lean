/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CircleBound.BoundOfOffReal
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CauchyExtension.IsBoundedExtDifferentiableAt
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `taylorCoef_eq`

Taylor coefficients along a line of parameters, and propagation of the extension from a small to a larger disc.

Archimedean step: T3 `taylorCoef_eq`
-/

open Complex Metric Set MeasureTheory Filter Topology

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

/-- the `n`-th Taylor coefficient at `0`, as an integral over the circle of radius `r` -/
noncomputable def taylorCoef (f : ℂ → ℂ) (r : ℝ) (n : ℕ) : ℂ :=
  (2 * Real.pi * I)⁻¹ * ∫ θ in (0:ℝ)..2 * Real.pi, deriv (circleMap 0 r) θ * ((circleMap 0 r θ)⁻¹ ^ n * ((circleMap 0 r θ)⁻¹ * f (circleMap 0 r θ)))

theorem taylorCoef_eq (f : ℂ → ℂ) (r : ℝ) (n : ℕ) : taylorCoef f r n = cauchyPowerSeries f 0 r n fun _ => 1 := by
  rw [cauchyPowerSeries_apply]
  simp [taylorCoef, circleIntegral]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
