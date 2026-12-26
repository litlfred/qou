/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.Prefactors.SplitDual
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `prefactor_zero`

The first identity between the prefactors and the residues.

Archimedean step: T3 `prefactor_zero`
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

theorem prefactor_zero {τ z : ℂ} (h : 0 < τ.im) (hz : OffLattice z τ) (p : Param n) : prefactor 0 z p τ = 1 := by
  have := th_ne_zero h hz
  unfold th at this
  simp only [prefactor, Bconst, if_pos, b, Fin.cons_zero, inv_mul_cancel₀ (e_ne_zero _), one_mul]
  exact div_self this

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
