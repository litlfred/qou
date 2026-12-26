/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.Assembly.PrefactorRegularOf

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `wronskCocycle_eq`

The modularity clause, for every matrix in `SL(2, ℤ)`.

Archimedean step: T3 `wronskCocycle_eq`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one jfac nfac actT cocycle slash entries_det jfac_mul actT_mul cutPlane latticeTranslates)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric

open scoped MatrixGroups

open MathlibExt.QPochhammerTheta

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

variable {n : ℕ}

theorem wronskCocycle_eq {γ : SL(2, ℤ)} {z τ : ℂ} {p : Param n} (h : BothLoci γ z p τ) (hE : PrefactorRegular z p τ) (hr : RegularPoint z p τ) (i j : Fin (n + 1)) :
    cocycle kappaU U γ z p τ i j = entry (wronskCocycle γ z p τ) i j :=
  cocycle_entry kappaU (U_eq h.1) (U_eq h.2.2.1) (wronskCont_det h.1.1 hr.rp (hE.en h.1.1 hr.rp)) i j

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
