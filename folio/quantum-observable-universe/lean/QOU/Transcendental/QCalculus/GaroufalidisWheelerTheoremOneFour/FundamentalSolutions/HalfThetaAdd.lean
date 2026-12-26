/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerConnection.RowLow
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `halfTheta_add`

`U = V M` for the continued `U`, for `|q| < 1` and for `|q| > 1`.

Archimedean step: T3 `halfTheta_add`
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

theorem halfTheta_add (h : 0 < σ.im) (y : ℂ) : halfTheta (y + σ) σ = -e (-y - σ / 2) * halfTheta y σ := by
  change e ((y + σ) / 2) * th (y + σ) σ = -e (-y - σ / 2) * (e (y / 2) * th y σ)
  rw [th_add h, ← e_add, ← e_neg]
  have : e ((y + σ) / 2) * e (-(σ + y)) = e (-y - σ / 2) * e (y / 2) := by rw [← e_add, ← e_add]; congr 1; ring
  linear_combination (-th y σ) * this

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
