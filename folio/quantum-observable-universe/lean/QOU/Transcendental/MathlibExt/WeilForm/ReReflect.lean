import Mathlib.Analysis.Complex.Basic

/-!
# Reflection in the critical line: real parts

Step of Weil's criterion, `QOU.Transcendental.Zeta.WeilPositivity.RhIffWeilPositivity`.

Archimedean step: T3 re_reflect
-/

set_option autoImplicit false

namespace WeilForm

open Complex ComplexConjugate

/-- Reflection in the line `Re s = 1/2` negates the distance from it. -/
theorem re_reflect (ρ : ℂ) : (1 - conj ρ).re - 1 / 2 = -(ρ.re - 1 / 2) := by simp; ring

end WeilForm
