import QOU.Transcendental.MassTheory.CrewPartialTheta.BorelKernel.SummableMedCoeff

/-!
# Resurgence of partial theta series: the Borel transform as a kernel sum: `pole_eq`

A step of `BorelKernel`.

Archimedean step: T2 pole_eq
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- The coefficients of the Borel transform as a kernel sum over the squares. -/
noncomputable def kerCoeff (N : ℕ) (g : ℤ → ℂ) (m : ℕ) : ℂ :=
  -(3 * N / (4 * π ^ 2)) * (sq (four N g) m / m)

/-- The step of the singular points. -/
noncomputable def step (N b : ℕ) : ℝ := b * π ^ 2 / N ^ 2

theorem pole_eq (N b l : ℕ) : pole N b l = step N b * (l * l : ℕ) := by
  rw [pole, step]; push_cast; ring

end MathlibExt.PartialTheta
