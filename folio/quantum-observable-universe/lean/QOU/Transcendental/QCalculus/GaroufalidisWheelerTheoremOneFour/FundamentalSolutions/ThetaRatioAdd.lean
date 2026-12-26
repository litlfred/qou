/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FundamentalSolutions.HalfThetaAdd

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `thetaRatio_add`

`U = V M` for the continued `U`, for `|q| < 1` and for `|q| > 1`.

Archimedean step: T3 `thetaRatio_add`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one jfac nfac actT cocycle latticeTranslates)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b InLattice Resonant kappaU kappaV img gSol Mexp)

open QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection (Mexp_nat)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

open scoped MatrixGroups

variable {n : ℕ} {σ : ℂ}

theorem thetaRatio_add (h : 0 < σ.im) (x y : ℂ) {x' y' : ℂ} (hx : x' = x + σ) (hy : y' = y + σ) : thetaRatio x' y' σ = e (y - x) * thetaRatio x y σ := by
  subst hx hy
  unfold thetaRatio
  rw [halfTheta_add h, halfTheta_add h, neg_mul, neg_mul, neg_div_neg_eq, mul_div_mul_comm, ← e_sub]
  congr 2; ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
