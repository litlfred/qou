import QOU.BringsSurface.CurveTriangulation.ChamberTable

/-!
# Conjugation and centralisers in the symmetric group on five letters

The facts on involutions of `S₅` that put the three side reflections of a fundamental triangle of
Bring's curve in standard form `s5`, `s4`, `s2`. Each is a finite check.
-/

set_option autoImplicit false

namespace QOU.Brings.ChamberTable

open Equiv

/-- Every odd involution is conjugate to `s5`. -/
theorem conjA : ∀ a : Perm (Fin 5), a * a = 1 → Perm.sign a = -1 → ∃ h, h * a * h⁻¹ = s5 := by decide +kernel

/-- An even involution whose product with `s5` is an involution is trivial, or conjugate to `s4` by an
element that commutes with `s5`. -/
theorem conjB : ∀ b : Perm (Fin 5), b * b = 1 → Perm.sign b = 1 → (s5 * b) * (s5 * b) = 1 → b = 1 ∨
    ∃ h, h * s5 * h⁻¹ = s5 ∧ h * b * h⁻¹ = s4 := by decide +kernel

/-- The third reflection is conjugate to `s2` by an element that commutes with `s5` and `s4`. -/
theorem conjC : ∀ c : Perm (Fin 5), (c * c = 1 ∧ Perm.sign c = 1) ∧ ((s4 * c) ^ 5 = 1 ∧ (s5 * c) ^ 4 = 1 ∧
    (s5 * c) ^ 2 ≠ 1) → ∃ h, h * s5 * h⁻¹ = s5 ∧ h * s4 * h⁻¹ = s4 ∧ h * c * h⁻¹ = s2 := by decide +kernel

/-- The five-cycle `s4 * s2` commutes only with its powers. -/
theorem cent0 : ∀ g : Perm (Fin 5), g * (s4 * s2) = (s4 * s2) * g → ∃ m : Fin 5, g = (s4 * s2) ^ m.val := by
  decide +kernel

/-- The four-cycle `s5 * s2` commutes only with its powers. -/
theorem cent1 : ∀ g : Perm (Fin 5), g * (s5 * s2) = (s5 * s2) * g → ∃ m : Fin 4, g = (s5 * s2) ^ m.val := by
  decide +kernel

/-- An odd involution fixes two letters. -/
theorem odd_fix : ∀ g : Perm (Fin 5), g * g = 1 → Perm.sign g = -1 → ∃ i j, i ≠ j ∧ g i = i ∧ g j = j := by
  decide +kernel

end QOU.Brings.ChamberTable
