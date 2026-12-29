/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LineIdentity.MexpD
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `phi_qhSeries`

The solutions at `t = 0`, continued to all `z`, and the solutions at `t = ∞`, are analytic in the variable and the parameters.

Archimedean step: T3 `phi_qhSeries`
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

/-- the solution (14) at `t = 0`, continued to all `z` -/
noncomputable def contSolution (j : Fin (n + 1)) (z : ℂ) (p : Param n) (τ : ℂ) : ℂ := prefactor j z p τ * qhCont (nodeParam (a p) (b τ p) (e τ) j (e z))

/-- the series (12) of a solution, with the parameters of the `j`-th node -/
theorem phi_qhSeries (A B : Fin (n + 1) → ℂ) (q t : ℂ) (j : Fin (n + 1)) (hb : B j ≠ 0) :
    phi (fun i => q * A i / B j) (fun i => q * B (j.succAbove i) / B j) q t = qhSeries (nodeParam A B q j t) := by
  rw [qhSeries]
  unfold phi
  refine tsum_congr fun k => ?_
  rw [prod_nodeParam, upperTerm, mul_comm]
  congr 1
  simp only [prod_qPochFin]
  rw [Finset.prod_comm (s := Finset.range k)]
  simp only [Finset.prod_div_distrib]
  congr 1
  rw [Fin.prod_univ_succAbove _ j, mul_div_cancel_right₀ _ hb, mul_comm]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
