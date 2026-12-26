/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.LevelsAndLines
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FirstPrefactorIdentity.PreOne

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `e_sum`

The dual parameters, and the product of a residue and its dual.

Archimedean step: T3 `e_sum`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst InLattice Resonant)

variable {n : ℕ}

theorem e_sum {κ : Type*} (s : Finset κ) (f : κ → ℂ) : e (∑ i ∈ s, f i) = ∏ i ∈ s, e (f i) := by
  unfold QOU.QCalculus.GaroufalidisWheelerSlash.e; rw [Finset.mul_sum, exp_sum]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
