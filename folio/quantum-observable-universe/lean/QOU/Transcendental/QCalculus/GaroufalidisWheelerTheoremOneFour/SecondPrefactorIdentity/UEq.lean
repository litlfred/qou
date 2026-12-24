/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SecondPrefactorIdentity.FSolEq

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `U_eq`

The second identity between the prefactors and the residues, and the Wronskian continued in `z`.

Archimedean step: T3 `U_eq`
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

theorem U_eq {τ z : ℂ} {p : Param n} (hU : ULocus z p τ) : ∀ i j, U z p τ i j = Module.End.entry (wronskCont z p τ) i j := fun i j => by
  obtain ⟨h, hz, -, -⟩ := hU
  have e1 : e (z + (i : ℕ) * τ) = e τ ^ (i : ℕ) * e z := by rw [e_add, e_nat_mul, mul_comm]
  have hz' : ‖e (z + (i : ℕ) * τ)‖ < 1 := by
    rw [e1, norm_mul, norm_pow]
    exact mul_lt_one_of_nonneg_of_lt_one_right (pow_le_one₀ (norm_nonneg _) (norm_e_lt h).le) (norm_nonneg _) hz
  show fSol j (z + (i : ℕ) * τ) p τ = _
  rw [wronskCont, Module.End.entry_mul_scale, normWronsk, Module.End.entry_ofEntries, fSol_eq h p hz', prefactor_add_nat h, e1]
  ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
