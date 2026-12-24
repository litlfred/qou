/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerThetaConstants.PochShiftNe

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `pochInv_ne`

The constants of the solutions for `|q| > 1` as quotients of theta functions and q-Pochhammer symbols.

Archimedean step: T3 `pochInv_ne`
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

theorem pochInv_ne {y : ℂ} (hy : ¬ InLattice y σ) : pochInv y σ ≠ 0 := by
  unfold pochInv; rw [← e_neg]
  exact qPoch_ne_zero h fun k m hk => hy ⟨-m, k, by push_cast; linear_combination -hk⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
