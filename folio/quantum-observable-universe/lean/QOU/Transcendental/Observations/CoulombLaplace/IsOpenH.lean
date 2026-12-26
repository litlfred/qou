import QOU.Transcendental.Observations.CoulombLaplace.HasDerivAtF

/-!
# CoulombLaplace: `isOpen_H`

One archimedean statement of `QOU.Transcendental.Observations.CoulombLaplace`.

Archimedean step: T3 isOpen_H
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombLaplace

open MeasureTheory Set Filter Topology Polynomial InnerProductSpace
open QOU.Transcendental.Observations.CoulombFormDomain

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {u : L2}

/-- The right half plane. -/
def H : Set ℂ := {z | 0 < z.re}

theorem isOpen_H : IsOpen H := isOpen_lt continuous_const Complex.continuous_re

end QOU.Transcendental.Observations.CoulombLaplace
