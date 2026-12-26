/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CocycleRelation.WronskCocycleUnit

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `wronskCont_add_int`

The cocycle relation, and the cocycles of the translations.

Archimedean step: T3 `wronskCont_add_int`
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

theorem wronskCont_add_int (z : ℂ) (p : Param n) (τ : ℂ) (k : ℤ) : wronskCont z p (τ + k) = wronskCont z p τ := by
  have h1 : e (τ + k) = e τ := by rw [e_add, e_int, mul_one]
  have h2 : b (τ + k) p = b τ p := by unfold b; rw [h1]
  have h3 : ∀ j, prefactor j z p (τ + k) = prefactor j z p τ := fun j => by unfold prefactor Bconst; simp only [h1, h2]
  unfold wronskCont; simp only [h1, h2, h3]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
