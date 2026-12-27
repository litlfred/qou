/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerConstants.PochLowNe

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `theta_mul`

The constants of the solutions at `q` and at `q⁻¹`.

Archimedean step: T3 `theta_mul`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst InLattice Resonant)

open MathlibExt.QPochhammerTheta

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

variable {n : ℕ}

theorem theta_mul {x q : ℂ} (hx : x ≠ 0) (h : jacobiTheta x q⁻¹ ≠ 0) : (thetaLow x q * jacobiTheta x q⁻¹)⁻¹ = -x := by
  rw [thetaLow, jacobiTheta_inv hx, mul_inv, inv_inv, mul_assoc, mul_inv_cancel₀ h, mul_one]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
