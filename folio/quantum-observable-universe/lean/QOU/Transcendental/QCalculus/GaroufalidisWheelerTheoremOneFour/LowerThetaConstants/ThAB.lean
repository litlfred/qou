/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerThetaConstants.PQNe
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `th_AB`

The constants of the solutions for `|q| > 1` as quotients of theta functions and q-Pochhammer symbols.

Archimedean step: T3 `th_AB`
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

/-- the triple product -/
theorem th_AB (y : ℂ) : th y σ = pochShift y σ * pochInv y σ * qPochInf (e σ) (e σ) :=
  QOU.QCalculus.GaroufalidisWheelerConnection.theta_product (e_ne_zero _) (norm_e_lt h) (e_ne_zero y)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
