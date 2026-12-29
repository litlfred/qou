/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.BothSolutions.LatIsolatedBoth

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `unit_of_det`

One function extends the cocycles of `U` and `V` on both half planes, each on its own domain.

Archimedean step: T3 `unit_of_det`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero cocycle cutPlane latticeTranslates jfac actT monodromyLawAt_iff)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b U gSol ULocus VLocus InLattice Resonant kappaU kappaV img Mexp Mexp_modular)

open QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection (numerator_ne_zero)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

open MathlibExt.QPochhammerTheta (jacobiTheta)

open scoped MatrixGroups

variable {n : ℕ}

theorem unit_of_det {z τ : ℂ} {p : Param n} (hV : VLocus z p τ) : IsUnit (ofEntries (QOU.QCalculus.GaroufalidisWheelerHypergeometric.V z p τ)) := by
  rw [LinearMap.isUnit_iff_isUnit_det, ← LinearMap.det_toMatrix', show LinearMap.toMatrix' (ofEntries (QOU.QCalculus.GaroufalidisWheelerHypergeometric.V z p τ)) =
    QOU.QCalculus.GaroufalidisWheelerHypergeometric.V z p τ from funext fun i => funext fun j => (toMatrix_entry _ i j).trans (entry_ofEntries _ i j)]
  exact hV.2.2

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
