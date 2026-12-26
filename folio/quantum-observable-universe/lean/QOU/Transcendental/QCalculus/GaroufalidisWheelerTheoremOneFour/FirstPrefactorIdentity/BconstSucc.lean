/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FirstPrefactorIdentity.PrefactorZero
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `Bconst_succ`

The first identity between the prefactors and the residues.

Archimedean step: T3 `Bconst_succ`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th th_S)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst InLattice Resonant)

open MathlibExt.QPochhammerTheta

variable {n : ℕ}

/-- `Bconst` in factored form -/
theorem Bconst_succ (j : Fin n) (p : Param n) (τ : ℂ) : Bconst j.succ p τ =
    (∏ i, qPochInf (a p i) (e τ)) * (∏ i, qPochInf (e τ * b τ p i / b τ p j.succ) (e τ)) /
      ((∏ i, qPochInf (e τ * a p i / b τ p j.succ) (e τ)) * ∏ i, qPochInf (b τ p i) (e τ)) * qPochInf (e τ) (e τ) ^ 3 / th (p.2 j - τ) τ := by
  simp only [Bconst, if_neg (Fin.succ_ne_zero j), Finset.prod_div_distrib, Finset.prod_mul_distrib]
  congr 2
  rw [e_sub, div_eq_inv_mul]; rfl

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
