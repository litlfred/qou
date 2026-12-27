/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.BothHalfPlanes.LowerCocycleUnit

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `prefactor_congr'`

The continued cocycle of every matrix, on both half planes.

Archimedean step: T3 `prefactor_congr'`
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

theorem prefactor_congr' {z τ τ' : ℂ} {p p' : Param n} (hq : e τ = e τ') (ha : a p = a p') (hb : b τ p = b τ' p') (j : Fin (n + 1)) : prefactor j z p τ = prefactor j z p' τ' := by
  simp only [prefactor, Bconst, ha, hb, hq]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
