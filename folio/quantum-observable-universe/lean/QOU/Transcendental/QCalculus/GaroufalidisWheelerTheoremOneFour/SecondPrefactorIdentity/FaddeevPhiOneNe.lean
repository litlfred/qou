/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.LevelsAndLines
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.DualParameters.PoleResiduePair

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `faddeevPhi_one_ne`

The second identity between the prefactors and the residues, and the Wronskian continued in `z`.

Archimedean step: T3 `faddeevPhi_one_ne`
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

theorem faddeevPhi_one_ne {τ : ℂ} (h : τ ∈ slitPlane) : faddeevPhi 1 τ ≠ 0 := by
  have hb := sqrtBranch_re_pos h
  have hi := inv_sb_re_pos h
  have hb0 := sb_ne h
  refine faddeevPhi_strip_ne_zero h (by rw [one_div]; exact hi) (by rw [one_div]; linarith)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
