/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerSolutionsDual.GLowEq
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `monodromyDiag_eq`

The connection formula for `|q| > 1`, off the poles of both sides.

Archimedean step: T3 `monodromyDiag_eq`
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

/-- the row constants in terms of theta functions -/
theorem monodromyDiag_eq (l : Fin (n + 1)) (p : Param n) (σ : ℂ) :
    monodromyDiag l p σ = (∏ k, if k = l then 1 else th (p.1 k - p.1 l) σ / th (p.1 k) σ) * ∏ k, th (p.2 k) σ / th (p.2 k - p.1 l) σ := by
  have f1 : ∀ k, (if k = l then 1 else thetaRatio (p.1 k - p.1 l) (p.1 k) σ) = e (if k = l then 0 else -p.1 l / 2) * if k = l then 1 else th (p.1 k - p.1 l) σ / th (p.1 k) σ := fun k => by
    split_ifs
    · rw [e_zero', one_mul]
    · rw [thetaRatio_eq]; congr 2; ring
  unfold monodromyDiag
  rw [Finset.prod_congr rfl fun k _ => f1 k, Finset.prod_congr rfl fun k _ => (thetaRatio_eq _ _ _).trans (by rw [sub_sub_cancel]),
    Finset.prod_mul_distrib, Finset.prod_mul_distrib, e_prod, e_prod]
  have k1 : ∑ k : Fin (n + 1), (if k = l then 0 else -p.1 l / 2) = -(n * (p.1 l / 2)) := by
    rw [Fin.sum_univ_succAbove _ l, if_pos rfl]; simp [Fin.succAbove_ne]; ring
  have k2 : e (∑ k : Fin (n + 1), (if k = l then 0 else -p.1 l / 2)) * e (∑ _k : Fin n, p.1 l / 2) = 1 := by
    rw [k1, ← e_add, ← e_zero']; congr 1; simp
  linear_combination ((∏ k, if k = l then 1 else th (p.1 k - p.1 l) σ / th (p.1 k) σ) * ∏ k, th (p.2 k) σ / th (p.2 k - p.1 l) σ) * k2

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
