/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ShiftedParameters.EFBPrime

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `e_FA'`

The parameters of the theorem in the coordinates of the state integral.

Archimedean step: T3 `e_FA'`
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

theorem e_FA' (τ : ℂ) (p : Param n) (i : Fin (n + 1)) : e ((shiftA p i + 1) / τ) = a (τ⁻¹ • p) i := by
  simp only [shiftA, a, sub_add_cancel, Prod.smul_fst, Pi.smul_apply, smul_eq_mul]; rw [div_eq_inv_mul]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
