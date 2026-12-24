/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ShiftedParameters.EShiftA

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `e_FB'`

The parameters of the theorem in the coordinates of the state integral.

Archimedean step: T3 `e_FB'`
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

theorem e_FB' {τ : ℂ} (h : τ ≠ 0) (p : Param n) (i : Fin (n + 1)) : e (shiftB τ p i / τ) = b (-1 / τ) (τ⁻¹ • p) i := by
  refine Fin.cases ?_ (fun i => ?_) i
  · simp only [shiftB, b, Fin.cons_zero]; rw [show (τ - 1) / τ = 1 + -1 / τ by field_simp; ring, e_add, e_one, one_mul]
  · simp only [shiftB, b, Fin.cons_succ, Prod.smul_snd, Pi.smul_apply, smul_eq_mul]; rw [div_eq_inv_mul]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
