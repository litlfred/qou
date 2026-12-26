/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SecondPrefactorIdentity.FaddeevPhiOneNe

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `resPh_ne`

The second identity between the prefactors and the residues, and the Wronskian continued in `z`.

Archimedean step: T3 `resPh_ne`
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

theorem resPh_ne {τ : ℂ} (h : τ ∈ slitPlane) : resPh τ ≠ 0 := by
  have hG := pow_ne_zero 2 (faddeevPhi_strip_ne_zero h (half_in h).1 (half_in h).2)
  unfold resPh
  refine mul_ne_zero (mul_ne_zero (mul_ne_zero (faddeevPhi_one_ne h) (inv_ne_zero hG)) (e_ne_zero _)) (div_ne_zero (slitPlane_ne_zero h) (by simp [Real.pi_ne_zero]))

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
