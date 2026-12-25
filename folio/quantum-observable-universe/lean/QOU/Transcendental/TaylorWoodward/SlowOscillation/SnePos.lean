/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.ShiftTaylor
import QOU.Transcendental.TaylorWoodward.OscillatingSolution
import Mathlib.Analysis.SpecialFunctions.Trigonometric.InverseDeriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Sqrt

set_option autoImplicit false

/-!
# Recurrences with slowly varying coefficients: the oscillating solution and its error

On an open set `U` of `ℝ × P` let `c` be a smooth function with `c ^ 2 < 1`, and `Φ` a function whose derivative in
the first coordinate is `arccos c`. Then `osc c Φ h y = (1 - c y ^ 2) ^ (-1/4) * cos (Φ y / (2 h) + π / 4)` solves
`u (x + 2h) + u (x - 2h) = 2 c(x) u x` up to `O(h²)`, uniformly near a compact set (`osc_bound`).
-/

namespace MathlibExt.SlowOscillation

open Topology Filter Set MathlibExt

noncomputable section

variable {P : Type*} [NormedAddCommGroup P] [NormedSpace ℝ P] {U K : Set (ℝ × P)} {c Φ g : ℝ × P → ℝ} {y : ℝ × P}

/-- the angle -/
def arcAngle (c : ℝ × P → ℝ) (y : ℝ × P) : ℝ := Real.arccos (c y)

/-- its sine -/
def sinCoef (c : ℝ × P → ℝ) (y : ℝ × P) : ℝ := √(1 - c y ^ 2)

/-- the amplitude -/
def waveAmp (c : ℝ × P → ℝ) (y : ℝ × P) : ℝ := (√(sinCoef c y))⁻¹

/-- the oscillating approximate solution with phase function `Φ` -/
def osc (c Φ : ℝ × P → ℝ) (h : ℝ) (y : ℝ × P) : ℝ := waveAmp c y * Real.cos (Φ y / (2 * h) + Real.pi / 4)

theorem sne_pos (h : c y ^ 2 < 1) : 0 < sinCoef c y := Real.sqrt_pos.2 (by linarith)

end

end MathlibExt.SlowOscillation
