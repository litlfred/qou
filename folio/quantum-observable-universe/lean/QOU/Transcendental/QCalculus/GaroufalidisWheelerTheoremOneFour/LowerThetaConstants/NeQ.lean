/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerThetaConstants.LowTh

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `ne_q`

The constants of the solutions for `|q| > 1` as quotients of theta functions and q-Pochhammer symbols.

Archimedean step: T3 `ne_q`
-/

open Complex Metric Set Filter Topology Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst Aconst fSol gSol InLattice Resonant phi)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

open MathlibExt.QPochhammerTheta (jacobiTheta qPochInf jacobiTheta_inv)

variable {n : ℕ}

set_option linter.unusedSectionVars false

variable {σ : ℂ} (h : 0 < σ.im)

include h

variable {p : Param n}

theorem ne_q {y : ℂ} (hy : ¬ InLattice y σ) : e y ≠ e (-σ) := fun h1 => by
  have h2 : e (y + σ) = 1 := by rw [e_add, h1, ← e_add, neg_add_cancel, e_zero']
  obtain ⟨m, hm⟩ := e_eq_one h2
  exact hy ⟨m, -1, by push_cast; linear_combination hm⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
