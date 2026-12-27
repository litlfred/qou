/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerSolutionsDual.ContSolutionLowZero
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `contSolutionLow_succ`

The solutions for `|q| > 1` in terms of those at `q⁻¹` with the opposite parameters.

Archimedean step: T3 `contSolutionLow_succ`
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

theorem contSolutionLow_succ (hr : -σ ∉ Resonant p) (j : Fin n) {z : ℂ} (hw : ¬ InLattice (z + formShift p) σ) (hwb : ¬ InLattice (z + formShift p - p.2 j) σ) :
    contSolutionLow j.succ z p (-σ) = -(e (p.2 j - formShift p) * (th (p.2 j) σ / qPochInf (e σ) (e σ) ^ 3) ^ 2 * (∏ k, th (p.2 j - p.1 k) σ / th (p.1 k) σ) *
      (∏ k, if k = j then 1 else th (p.2 k) σ / th (p.2 j - p.2 k) σ)) * (th z σ * th (z + formShift p) σ / (th (z + p.2 j) σ * th (z + formShift p - p.2 j) σ)) *
      contSolution j.succ (z + formShift p + σ) (-p) σ := by
  have t1 := th_ne h hw
  have t2 := th_ne h hwb
  unfold contSolutionLow contSolution prefactor
  rw [dualNodeParam_neg, Bconst_low h hr, low_th0 h, show b (-σ) p j.succ = e (p.2 j) from rfl, low_th2 h, show b σ (-p) j.succ = e (-p.2 j) from rfl,
    show jacobiTheta ((e σ)⁻¹ * e (-p.2 j) * e (z + formShift p + σ)) (e σ) = th (z + formShift p - p.2 j) σ by unfold th; rw [← e_neg, ← e_add, ← e_add]; congr 2; ring,
    show jacobiTheta (e (z + formShift p + σ)) (e σ) = th (z + formShift p + σ) σ from rfl, th_add h, show e (p.2 j - formShift p) = e (p.2 j) * e z / e (z + formShift p) by rw [← e_add, ← e_sub]; congr 1; ring]
  have y1 := e_ne_zero σ; have y2 := e_ne_zero (z + formShift p); have y3 := e_ne_zero z
  generalize ∏ k : Fin (n + 1), th (p.2 j - p.1 k) σ / th (p.1 k) σ = X
  generalize (∏ k : Fin n, if k = j then 1 else th (p.2 k) σ / th (p.2 j - p.2 k) σ) = Y
  generalize qhCont (nodeParam (a (-p)) (b σ (-p)) (e σ) j.succ (e (z + formShift p + σ))) = F
  generalize Bconst _ _ _ = B
  generalize th (z + formShift p) σ = A1 at *
  generalize th (z + formShift p - p.2 j) σ = A2 at *
  generalize th (z + p.2 j) σ = A3
  generalize th z σ = A4
  generalize th (p.2 j) σ / _ = A5
  by_cases integrand : A3 = 0
  · subst integrand; simp
  field_simp

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
