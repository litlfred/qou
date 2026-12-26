/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerThetaConstants.ThetaRatioEq

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `low_poch`

The constants of the solutions for `|q| > 1` as quotients of theta functions and q-Pochhammer symbols.

Archimedean step: T3 `low_poch`
-/

open Complex Metric Set Filter Topology Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst Aconst fSol gSol InLattice Resonant phi)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

open MathlibExt.QPochhammerTheta (jacobiTheta qPochInf jacobiTheta_inv)

variable {n : ℕ}

set_option linter.unusedSectionVars false

variable {σ : ℂ} (h : 0 < σ.im)

include h

variable {p : Param n}

theorem low_poch {y : ℂ} (hy : e y ≠ e (-σ)) : pochLow (e y) (e (-σ)) = (pochShift y σ)⁻¹ := by
  rw [pochLow_ne hy, e_neg, inv_inv]; rfl

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
