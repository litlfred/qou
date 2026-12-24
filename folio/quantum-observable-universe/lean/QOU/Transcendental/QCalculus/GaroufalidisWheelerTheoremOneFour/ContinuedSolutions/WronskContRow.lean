/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ContinuedSolutions.PhiQhSeries

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `wronskCont_row`

The solutions at `t = 0`, continued to all `z`, and the solutions at `t = ∞`, are analytic in the variable and the parameters.

Archimedean step: T3 `wronskCont_row`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst Aconst fSol gSol InLattice Resonant phi Mexp)

open QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection (NonResonant row_eq)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

open MathlibExt.QPochhammerTheta (jacobiTheta qPochInf)

variable {n : ℕ} {τ : ℂ}

theorem wronskCont_row (h : 0 < τ.im) (z : ℂ) (p : Param n) (i j : Fin (n + 1)) : entry (wronskCont z p τ) i j = contSolution j (z + (i : ℕ) * τ) p τ := by
  have e1 : e (z + (i : ℕ) * τ) = e τ ^ (i : ℕ) * e z := by rw [e_add, e_nat_mul, mul_comm]
  rw [wronskCont, Module.End.entry_mul_scale, normWronsk, Module.End.entry_ofEntries, contSolution, prefactor_add_nat h, e1]
  ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
