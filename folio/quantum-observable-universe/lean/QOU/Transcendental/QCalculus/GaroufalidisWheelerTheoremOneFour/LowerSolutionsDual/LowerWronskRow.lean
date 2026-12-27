/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerSolutionsDual.PhiGInv

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `lowerWronsk_row`

The solutions for `|q| > 1` in terms of those at `q⁻¹` with the opposite parameters.

Archimedean step: T3 `lowerWronsk_row`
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

/-- the solution at `t = 0` for `|q| > 1`, continued to all `z` -/
noncomputable def contSolutionLow (j : Fin (n + 1)) (z : ℂ) (p : Param n) (τ : ℂ) : ℂ :=
  BconstLow j p τ * thetaLow ((e τ)⁻¹ * b τ p j * e z) (e τ) / thetaLow (e z) (e τ) * qhCont (dualNodeParam (a (inverseParam τ p)) (b (-τ) (inverseParam τ p)) (e (-τ)) j (e z))

/-- the continued Wronskian for `|q| > 1`, row by row -/
theorem lowerWronsk_row {z τ : ℂ} (h : τ.im < 0) {p : Param n} (hr : RegularStrip z p τ) (hE : PrefactorRegular z p τ) (i j : Fin (n + 1)) : entry (lowerWronsk z p τ) i j = contSolutionLow j (z + (i : ℕ) * τ) p τ := by
  have hr' : RegularStrip (z + (i : ℕ) * τ) p τ := by simpa using hr.shift 0 (i : ℕ)
  have e1 : ((e (-τ)) ^ (i : ℕ))⁻¹ * e z = e (z + (i : ℕ) * τ) := by rw [e_neg, inv_pow, inv_inv, e_add, e_nat_mul, mul_comm]
  have hb := b_ne τ p j
  have h0 := e_ne_zero τ
  symm
  unfold contSolutionLow
  rw [pre_low h hr' (hE.shift i), prefactor_low h, lowerWronsk, entry_mul_scale, entry_transp, dualWronsk, entry_ofEntries, e1, show nodeWeight (b (-τ) (inverseParam τ p)) j = nodeWeight (b τ p) j from nodeWeight_inverseParam τ p j, b_inverseParam, e_neg,
    show (e τ)⁻¹ / ((e τ ^ 2)⁻¹ * b τ p j) = e τ / b τ p j by field_simp]
  simp only [div_eq_mul_inv, mul_inv, inv_inv]
  ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
