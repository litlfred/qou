/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerConstants.NodeWeightInverseParam

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `pochLow_ne`

The constants of the solutions at `q` and at `q⁻¹`.

Archimedean step: T3 `pochLow_ne`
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

/-- the solution for `|q| > 1`, continued to all `z`: the transposed inverse of the solution at `q⁻¹`, up to rational functions -/
noncomputable def lowerWronsk (z : ℂ) (p : Param n) (τ : ℂ) : Module.End ℂ (Fin (n + 1) → ℂ) :=
  transp (dualWronsk (a (inverseParam τ p)) (b (-τ) (inverseParam τ p)) (e (-τ)) (e z)) * scale fun j => dualitySign ℂ j / (nodeWeight (b τ p) 0 * prefactor j z (inverseParam τ p) (-τ))

theorem pochLow_ne {x q : ℂ} (h : x ≠ q) : pochLow x q = (qPochInf (q⁻¹ * x) q⁻¹)⁻¹ := if_neg h

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
