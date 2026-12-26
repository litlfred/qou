/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CocycleRelation.WronskContAddInt

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `wronskCocycle_invShift`

The cocycle relation, and the cocycles of the translations.

Archimedean step: T3 `wronskCocycle_invShift`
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

theorem wronskCocycle_invShift (k : ℤ) (z : ℂ) (p : Param n) (τ : ℂ) : wronskCocycle (invShift k) z p τ = cocycleS z p (τ + k) := by
  unfold wronskCocycle cocycleS
  rw [jfac_invShift, actT_invShift, wronskCont_add_int]
  congr 3; funext j
  unfold kappaU diagWeight; split_ifs <;> simp

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
