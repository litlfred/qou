/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerConnectionGeneric.MonodromyDiagEq
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `monodromyCoef_eq`

The connection formula for `|q| > 1`, off the poles of both sides.

Archimedean step: T3 `monodromyCoef_eq`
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

theorem monodromyCoef_eq (j : Fin n) (p : Param n) (σ : ℂ) :
    monodromyCoef j p σ = e (-formShift p) * ((∏ k, th (p.2 j - p.1 k) σ / th (p.1 k) σ) * ∏ k, if k = j then 1 else th (p.2 k) σ / th (p.2 j - p.2 k) σ) := by
  have f1 : ∀ k, (if k = j then 1 else thetaRatio (p.2 k) (p.2 j - p.2 k) σ) = e (p.2 k - p.2 j / 2 - if k = j then p.2 j / 2 else 0) * if k = j then 1 else th (p.2 k) σ / th (p.2 j - p.2 k) σ := fun k => by
    split_ifs with hk
    · rw [hk, show p.2 j - p.2 j / 2 - p.2 j / 2 = 0 by ring, e_zero', one_mul]
    · rw [thetaRatio_eq]; congr 2; ring
  unfold monodromyCoef
  rw [Finset.prod_congr rfl fun k _ => f1 k, Finset.prod_congr rfl fun k _ => (thetaRatio_eq _ _ _).trans (by rw [show (p.2 j - p.1 k - p.1 k) / 2 = p.2 j / 2 - p.1 k by ring]),
    Finset.prod_mul_distrib, Finset.prod_mul_distrib, e_prod, e_prod]
  have k2 : e (∑ k : Fin (n + 1), (p.2 j / 2 - p.1 k)) * e (∑ k, (p.2 k - p.2 j / 2 - if k = j then p.2 j / 2 else 0)) = e (-formShift p) := by
    rw [← e_add]; congr 1
    simp only [Finset.sum_sub_distrib, Finset.sum_ite_eq', Finset.mem_univ, if_true, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, formShift]
    push_cast; ring
  linear_combination ((∏ k, th (p.2 j - p.1 k) σ / th (p.1 k) σ) * ∏ k, if k = j then 1 else th (p.2 k) σ / th (p.2 j - p.2 k) σ) * k2

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
