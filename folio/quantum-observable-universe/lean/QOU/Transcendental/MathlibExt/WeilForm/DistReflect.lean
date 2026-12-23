import Mathlib.Analysis.Complex.Basic

/-!
# Reflection in the critical line: distances

Step of Weil's criterion, `QOU.Transcendental.Zeta.WeilPositivity.RhIffWeilPositivity`.

Archimedean step: T3 dist_reflect
-/

set_option autoImplicit false

namespace WeilForm

open Complex ComplexConjugate

/-- Reflection in the line `Re s = 1/2` preserves the distance to `1/2`. -/
theorem dist_reflect (ρ : ℂ) : ‖(1 - conj ρ) - 1 / 2‖ = ‖ρ - 1 / 2‖ := by
  rw [show (1 - conj ρ) - 1 / 2 = -conj (ρ - 1 / 2) by
    simp only [map_sub, map_div₀, map_one, map_ofNat]; ring, norm_neg, norm_conj]

end WeilForm
