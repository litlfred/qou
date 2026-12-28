/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CocycleRelation.WronskCocycleMul

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `wronskCocycle_unit`

The cocycle relation, and the cocycles of the translations.

Archimedean step: T3 `wronskCocycle_unit`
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

/-- the cocycle has invertible values -/
theorem wronskCocycle_unit (γ : SL(2, ℤ)) {z τ : ℂ} {p : Param n} (h : 0 < τ.im) (hr : RegularPoint z p τ) (hE : PrefactorRegular z p τ) : IsUnit (wronskCocycle γ z p τ) := by
  have hj := jfac_ne γ h
  have hi := actT_im γ h
  have r1 := hr.act γ hj
  have r2 := hE.act γ hj
  refine ((wronskCont_det hi r1.rp (r2.en hi r1.rp)).mul (IsUnit.of_mul_eq_one (scale fun i => jfac γ τ ^ kappaU i) ?_)).mul (wronskCont_det h hr.rp (hE.en h hr.rp)).ringInverse
  rw [scale_mul, ← scale_one]
  refine congrArg scale (funext fun i => ?_)
  rw [← zpow_add₀ hj, neg_add_cancel, zpow_zero]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
