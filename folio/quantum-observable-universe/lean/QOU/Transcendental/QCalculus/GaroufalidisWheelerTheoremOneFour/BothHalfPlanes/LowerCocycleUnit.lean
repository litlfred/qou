/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.BothHalfPlanes.LowerCocycleMul

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `lowerCocycle_unit`

The continued cocycle of every matrix, on both half planes.

Archimedean step: T3 `lowerCocycle_unit`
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

theorem lowerCocycle_unit (γ : SL(2, ℤ)) {z τ : ℂ} {p : Param n} (h : τ.im < 0) (hr : RegularPoint z p τ) (hE : PrefactorRegular z p τ) : IsUnit (lowerCocycle γ z p τ) := by
  have hj := jfac_ne_low γ h
  refine ((lowerWronsk_unit (actT_im_low γ h) (hr.act γ hj).rp (hE.act γ hj)).mul (IsUnit.of_mul_eq_one (scale fun i => jfac γ τ ^ (-kappaU i)) ?_)).mul (lowerWronsk_unit h hr.rp hE).ringInverse
  rw [scale_mul, ← scale_one]
  refine congrArg scale (funext fun i => ?_)
  rw [← zpow_add₀ hj, add_neg_cancel, zpow_zero]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
