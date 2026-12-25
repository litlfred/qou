/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.LevelsAndLines
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ModularAction.PrefactorRegularEn
import Mathlib.Analysis.Complex.UpperHalfPlane.MoebiusAction

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `wronskCont_det`

The cocycle relation, and the cocycles of the translations.

Archimedean step: T3 `wronskCont_det`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one jfac nfac actT cocycle slash entries_det jfac_mul actT_mul)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b InLattice Resonant kappaU Bconst)

open scoped MatrixGroups

variable {n : ℕ}

/-- the cocycle of the continued Wronskian -/
noncomputable def wronskCocycle (γ : SL(2, ℤ)) (z : ℂ) (p : Param n) (τ : ℂ) : Module.End ℂ (Fin (n + 1) → ℂ) :=
  wronskCont (z / jfac γ τ) ((jfac γ τ)⁻¹ • p) (actT γ τ) * scale (fun i => jfac γ τ ^ (-kappaU i)) * Ring.inverse (wronskCont z p τ)

theorem wronskCont_det {z τ : ℂ} {p : Param n} (h : 0 < τ.im) (hr : RegularStrip z p τ) (hE : PrefactorNonzero z p τ) : IsUnit (wronskCont z p τ) :=
  IsUnit.of_mul_eq_one (a := (wronskCont_inv h hr hE))

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
