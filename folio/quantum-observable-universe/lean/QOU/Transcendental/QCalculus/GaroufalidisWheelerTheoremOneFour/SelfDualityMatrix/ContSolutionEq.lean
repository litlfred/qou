/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SelfDualityMatrix.MovesSolutionsAll
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ContinuedSolutions.WronskContRow

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Proposition 3.1: `contSolution_eq_nodeSol`

A step of the proof of equation (119), the self-duality of the solution matrices.

Archimedean step: T3 `contSolution_eq_nodeSol`

-- Ref: [garoufalidis-wheeler-modular] §3.2, Proposition 3.1.
-/

open Finset

open Polynomial (aeval aeval_eq_sum_range')

open MathlibExt.QPochhammerTheta

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

open MathlibExt.QDifference Module.End

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst InLattice Resonant)

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

variable {n : ℕ}

theorem contSolution_eq_nodeSol (j : Fin (n + 1)) (z : ℂ) (p : Param n) (τ : ℂ) :
    contSolution j z p τ = nodeSol (a p) (b τ p) (e τ) j (e z) := by
  rw [contSolution, nodeSol, prefactor, Bconst, nodeConst, mul_div_assoc]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
