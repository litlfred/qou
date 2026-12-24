/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerThetaConstants.ThAB
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `th_add`

The constants of the solutions for `|q| > 1` as quotients of theta functions and q-Pochhammer symbols.

Archimedean step: T3 `th_add`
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

theorem th_add (y : ℂ) : th (y + σ) σ = -(e σ * e y)⁻¹ * th y σ := by
  have h1 := QOU.QCalculus.GaroufalidisWheelerConnection.theta_shift (e_ne_zero σ) (norm_e_lt h) (e_ne_zero y)
  have h0 := mul_ne_zero (e_ne_zero σ) (e_ne_zero y)
  unfold th; rw [h1, e_add, mul_comm (e y), neg_mul, neg_mul, mul_neg, neg_neg, inv_mul_cancel_left₀ h0]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
