import QOU.Transcendental.MathlibExt.PowerStateIntegral.BilinearDefs
import MathlibExt.ArrayThree

/-!
# The solution matrix for the mirror image, definition

One step of the chain in `FiveTwoConnection.lean`.

Archimedean step: none.
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoConnection

open Complex.Faddeev ArrayThree

/-- The matrix of the series `H⁻₀, H⁻₁, H⁻₂` in the rows `m = −1, 0, 1`. -/
noncomputable def serMinus (κ : ℂ) : Mat3 ℂ :=
  ⟨jetZero 1 κ κ⁻¹, serOne 1 (-1) κ κ⁻¹, serTwo 1 (-1) κ κ⁻¹, jetZero 1 κ 1, serOne 1 0 κ 1, serTwo 1 0 κ 1,
    jetZero 1 κ κ, serOne 1 1 κ κ, serTwo 1 1 κ κ⟩

end QOU.QCalculus.FiveTwoConnection
