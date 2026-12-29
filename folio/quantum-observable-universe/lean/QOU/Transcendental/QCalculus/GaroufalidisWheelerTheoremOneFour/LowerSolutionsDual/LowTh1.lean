/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerSolutionsDual.LowTh0

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `low_th1`

The solutions for `|q| > 1` in terms of those at `q⁻¹` with the opposite parameters.

Archimedean step: T3 `low_th1`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst Aconst fSol gSol InLattice Resonant phi Mexp)

open QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection (NonResonant row_eq Mexp_shift)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

open MathlibExt.QPochhammerTheta (jacobiTheta qPochInf jacobiTheta_inv)

variable {n : ℕ} {σ : ℂ}

variable (h : 0 < σ.im) {p : Param n}

include h

theorem low_th1 (z y : ℂ) : thetaLow ((e (-σ))⁻¹ * y * e z) (e (-σ)) = thetaLow (y * e (z + σ)) (e (-σ)) := by
  rw [e_neg σ, inv_inv, e_add]; congr 1; ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
