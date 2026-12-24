/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerSolutionsDual.ContSolutionLowSucc
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `gLow_eq`

The solutions for `|q| > 1` in terms of those at `q⁻¹` with the opposite parameters.

Archimedean step: T3 `gLow_eq`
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

theorem gLow_eq (hr : -σ ∉ Resonant p) (l : Fin (n + 1)) {z : ℂ} (hw : ¬ InLattice (z + formShift p) σ) (hwa : ¬ InLattice (z + formShift p - p.1 l) σ) :
    gSolLow l z p (-σ) = ((∏ k, if k = l then 1 else th (p.1 k - p.1 l) σ / th (p.1 k) σ) * ∏ k, th (p.2 k) σ / th (p.2 k - p.1 l) σ) *
      (th z σ * th (z + formShift p) σ / (th (z + p.1 l) σ * th (z + formShift p - p.1 l) σ)) * gSol l (z + formShift p + σ) (-p) σ := by
  have t1 := th_ne h hw
  have t2 := th_ne h hwa
  unfold gSolLow gSol
  simp only
  rw [phiG_inv, Aconst_low h hr, show a p l = e (p.1 l) from rfl, low_th2 h, show a (-p) l = e (-p.1 l) from rfl,
    show thetaLow ((e (-σ))⁻¹ * e z) (e (-σ)) = (th z σ)⁻¹ by rw [e_mul3, low_th h, ← th_refl h z]; congr 2; ring,
    show jacobiTheta ((e σ)⁻¹ * e (-p.1 l) * e (z + formShift p + σ)) (e σ) = th (z + formShift p - p.1 l) σ by unfold th; rw [← e_neg, ← e_add, ← e_add]; congr 2; ring,
    show jacobiTheta ((e σ)⁻¹ * e (z + formShift p + σ)) (e σ) = th (z + formShift p) σ by unfold th; rw [← e_neg, ← e_add]; congr 2; ring]
  generalize (∏ k, if k = l then 1 else th (p.1 k - p.1 l) σ / th (p.1 k) σ) = X
  generalize ∏ k, th (p.2 k) σ / th (p.2 k - p.1 l) σ = Y
  generalize phi _ _ _ _ = F
  generalize Aconst _ _ _ = B
  generalize th (z + formShift p) σ = A1 at *
  generalize th (z + formShift p - p.1 l) σ = A2 at *
  by_cases integrand : th (z + p.1 l) σ = 0
  · rw [integrand]; simp
  generalize th (z + p.1 l) σ = A3 at *
  generalize th z σ = A4
  by_cases hB : A4 = 0
  · subst hB; simp
  field_simp

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
