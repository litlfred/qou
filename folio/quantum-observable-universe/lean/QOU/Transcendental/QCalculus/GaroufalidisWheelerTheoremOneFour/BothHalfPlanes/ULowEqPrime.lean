/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.BothHalfPlanes.PrefactorRegularOfLow

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `ULow_eq'`

The continued cocycle of every matrix, on both half planes.

Archimedean step: T3 `ULow_eq'`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one jfac nfac actT cocycle slash cutPlane entries_det jfac_mul actT_mul latticeTranslates)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst InLattice Resonant kappaU img IsModularOffResonant BothLoci)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

open MathlibExt.QPochhammerTheta (jacobiTheta)

open scoped MatrixGroups

variable {n : ℕ}

theorem ULow_eq' {z τ : ℂ} {p : Param n} (hU : ULowLocus z p τ) (hr : RegularPoint z p τ) (i j : Fin (n + 1)) : ULow z p τ i j = entry (lowerWronsk z p τ) i j :=
  ULow_eq hU.1 hr.rp (PrefactorRegular_of_low hU) i j (hU.2.1 i)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
