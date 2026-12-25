/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.LevelsAndLines
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerInversion.ContCocycleSLow
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `lowerWronsk_unit`

The continued cocycle of every matrix, on both half planes.

Archimedean step: T3 `lowerWronsk_unit`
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

/-- the cocycle of the solutions for `|q| > 1`, with the opposite weights -/
noncomputable def lowerCocycle (γ : SL(2, ℤ)) (z : ℂ) (p : Param n) (τ : ℂ) : Module.End ℂ (Fin (n + 1) → ℂ) :=
  lowerWronsk (z / jfac γ τ) ((jfac γ τ)⁻¹ • p) (actT γ τ) * scale (fun i => jfac γ τ ^ kappaU i) * Ring.inverse (lowerWronsk z p τ)

theorem lowerWronsk_unit {z τ : ℂ} (h : τ.im < 0) {p : Param n} (hr : RegularStrip z p τ) (hE : PrefactorRegular z p τ) : IsUnit (lowerWronsk z p τ) :=
  IsUnit.of_mul_eq_one (a := (lowerWronsk_inv h hr hE))

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
