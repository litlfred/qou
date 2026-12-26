/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerThetaConstants.ThNe
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `thetaRatio_eq`

The constants of the solutions for `|q| > 1` as quotients of theta functions and q-Pochhammer symbols.

Archimedean step: T3 `thetaRatio_eq`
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

omit h in
theorem thetaRatio_eq (x y σ : ℂ) : thetaRatio x y σ = e ((x - y) / 2) * (th x σ / th y σ) := by
  unfold thetaRatio halfTheta; rw [mul_div_mul_comm, ← e_sub, ← sub_div]; rfl

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
