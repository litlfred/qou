/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SecondPrefactorIdentity.PrefactorAddTau

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `prefactor_add_nat`

The second identity between the prefactors and the residues, and the Wronskian continued in `z`.

Archimedean step: T3 `prefactor_add_nat`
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

theorem prefactor_add_nat {τ : ℂ} (h : 0 < τ.im) (j : Fin (n + 1)) (z : ℂ) (p : Param n) (k : ℕ) : prefactor j (z + k * τ) p τ = (e τ / b τ p j) ^ k * prefactor j z p τ := by
  induction k with
  | zero => simp
  | succ k ih => rw [show z + ((k + 1 : ℕ) : ℂ) * τ = (z + k * τ) + τ by push_cast; ring, prefactor_add_tau h, ih, pow_succ]; ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
