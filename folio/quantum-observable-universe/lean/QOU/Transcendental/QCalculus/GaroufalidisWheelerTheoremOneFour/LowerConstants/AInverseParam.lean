/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.LevelsAndLines
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerPeriodSwap.NormIntegralExchangedParam
import MathlibExt.EndTranspose
import QOU.Core.GaroufalidisWheeler.ExchangedParameters
import QOU.Transcendental.QCalculus.GaroufalidisWheelerLowerSolutions
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ModularAction.PrefactorRegularEn
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `a_inverseParam`

The constants of the solutions at `q` and at `q⁻¹`.

Archimedean step: T3 `a_inverseParam`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst InLattice Resonant)

open MathlibExt.QPochhammerTheta

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

variable {n : ℕ}

theorem a_inverseParam (τ : ℂ) (p : Param n) (i : Fin (n + 1)) : a (inverseParam τ p) i = (e τ)⁻¹ * a p i := by
  simp only [a, inverseParam]; rw [e_sub, div_eq_inv_mul]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
