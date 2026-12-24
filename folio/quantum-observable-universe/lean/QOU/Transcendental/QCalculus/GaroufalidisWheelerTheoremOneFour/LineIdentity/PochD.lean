/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LineIdentity.PochNe

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `poch_d`

A function that is differentiable off finitely many lattices and vanishes far up in the plane is zero; the constants of the solutions are analytic in the parameters.

Archimedean step: T3 `poch_d`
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

variable (h : 0 < τ.im)

include h

theorem poch_d {y : ℂ → ℂ} {s : ℂ} (hy : DifferentiableAt ℂ y s) : DifferentiableAt ℂ (fun s => qPochInf (e (y s)) (e τ)) s :=
  (MathlibExt.QGamma.differentiable_pochInf (norm_e_lt h) _).comp s ((QOU.QCalculus.GaroufalidisWheelerConnection.differentiable_e _).comp s hy)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
