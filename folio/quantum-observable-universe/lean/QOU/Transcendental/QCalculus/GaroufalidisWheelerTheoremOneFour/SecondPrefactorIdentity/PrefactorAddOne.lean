/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SecondPrefactorIdentity.PreTwo

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `prefactor_add_one`

The second identity between the prefactors and the residues, and the Wronskian continued in `z`.

Archimedean step: T3 `prefactor_add_one`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst InLattice Resonant U ULocus fSol phi qPochFin wronskian)

open MathlibExt.QPochhammerTheta

variable {n : ℕ}

theorem prefactor_add_one (j : Fin (n + 1)) (z : ℂ) (p : Param n) (τ : ℂ) : prefactor j (z + 1) p τ = prefactor j z p τ := by
  unfold prefactor; rw [e_add, e_one, mul_one]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
