/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs

/-!
# Faddeev's integral on the axis: definitions
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

/-- the integrand `e^{-2ixs}/(s sinh(bs) sinh(s/b))` -/
noncomputable def axisIntegrand (b x : ℝ) (s : ℂ) : ℂ := exp (-(2 * I * x * s)) / (s * (sinh (b * s) * sinh (s / b)))

/-- the coefficient of `1/s` -/
noncomputable def axisResidue (b x : ℝ) : ℂ := -(2 * x ^ 2) - (b ^ 2 + (b:ℂ)⁻¹ ^ 2) / 6

/-- The point `(b + 1/b)/2 - iz` at which the integral is evaluated. -/
noncomputable def axisPoint (b z : ℂ) : ℂ := (b + b⁻¹) / 2 - I * z

/-- The points `w = k/b - jb`, `k ∈ ℤ`, `j ≥ 0`, where a total function satisfying the unguarded `b`-shift must vanish. -/
def zeroLattice (b : ℂ) : Set ℂ := {w | ∃ (k : ℤ) (j : ℕ), w * b = k - j * (b * b)}

/-- Faddeev's quantum dilogarithm as a total function: `1/extension` off `zeroLattice`, and `0` on it. -/
noncomputable def fibrePhi (b z : ℂ) : ℂ := (zeroLattice b)ᶜ.indicator (fun w => (extension b w)⁻¹) (axisPoint b z)

end Complex.Faddeev
