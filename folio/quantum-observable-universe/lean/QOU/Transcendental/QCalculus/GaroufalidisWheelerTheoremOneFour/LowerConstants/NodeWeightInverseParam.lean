/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerConstants.BInverseParam

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `nodeWeight_inverseParam`

The constants of the solutions at `q` and at `q⁻¹`.

Archimedean step: T3 `nodeWeight_inverseParam`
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

theorem nodeWeight_inverseParam (τ : ℂ) (p : Param n) (j : Fin (n + 1)) : nodeWeight (b (-τ) (inverseParam τ p)) j = nodeWeight (Fin.cons (e τ) fun i => e (p.2 i)) j := by
  show _ = nodeWeight (b τ p) j
  unfold nodeWeight
  refine Finset.prod_congr rfl fun i _ => ?_
  rw [b_inverseParam, b_inverseParam, mul_div_mul_left _ _ (inv_ne_zero (pow_ne_zero 2 (e_ne_zero τ)))]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
