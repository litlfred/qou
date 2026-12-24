/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FirstPrefactorIdentity.BconstSucc
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `prefactor_succ`

The first identity between the prefactors and the residues.

Archimedean step: T3 `prefactor_succ`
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

theorem prefactor_succ (j : Fin n) (z : ℂ) (p : Param n) (τ : ℂ) : prefactor j.succ z p τ = Bconst j.succ p τ * th (p.2 j + z - τ) τ / th z τ := by
  unfold prefactor th; congr 3
  rw [e_sub, e_add]; simp only [b, Fin.cons_succ]; rw [div_eq_inv_mul, mul_assoc]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
