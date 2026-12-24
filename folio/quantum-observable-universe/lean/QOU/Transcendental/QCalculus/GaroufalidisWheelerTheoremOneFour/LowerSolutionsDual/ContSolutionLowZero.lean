/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerSolutionsDual.LowTh2
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `contSolutionLow_zero`

The solutions for `|q| > 1` in terms of those at `q⁻¹` with the opposite parameters.

Archimedean step: T3 `contSolutionLow_zero`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst Aconst fSol gSol InLattice Resonant phi Mexp)

open QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection (NonResonant row_eq Mexp_shift)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

open MathlibExt.QPochhammerTheta (jacobiTheta qPochInf jacobiTheta_inv)

variable {n : ℕ} {σ : ℂ}

variable (h : 0 < σ.im) {p : Param n}

include h

/-- the first solution at `q` is the one at `q⁻¹` -/
theorem contSolutionLow_zero {z : ℂ} (hz : ¬ InLattice z σ) (hw : ¬ InLattice (z + formShift p) σ) : contSolutionLow 0 z p (-σ) = contSolution 0 (z + formShift p + σ) (-p) σ := by
  have t1 := th_ne h hz
  have t2 : th (z + formShift p + σ) σ ≠ 0 := by
    rw [th_add h]; exact mul_ne_zero (neg_ne_zero.2 (inv_ne_zero (mul_ne_zero (e_ne_zero _) (e_ne_zero _)))) (th_ne h hw)
  have t3 : thetaLow (e z) (e (-σ)) ≠ 0 := by rw [low_th0 h]; exact inv_ne_zero (mul_ne_zero (neg_ne_zero.2 (e_ne_zero _)) t1)
  unfold contSolutionLow contSolution prefactor
  rw [dualNodeParam_neg]
  congr 1
  simp only [BconstLow, Bconst, if_true]
  rw [show b (-σ) p 0 = e (-σ) from rfl, show b σ (-p) 0 = e σ from rfl, inv_mul_cancel₀ (e_ne_zero _), inv_mul_cancel₀ (e_ne_zero _), one_mul, one_mul, one_mul, one_mul,
    div_self t3]
  exact (div_self t2).symm

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
