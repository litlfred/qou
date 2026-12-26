/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerConstants.ETwo

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `b_inverseParam`

The constants of the solutions at `q` and at `q⁻¹`.

Archimedean step: T3 `b_inverseParam`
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

theorem b_inverseParam (τ : ℂ) (p : Param n) (i : Fin (n + 1)) : b (-τ) (inverseParam τ p) i = (e τ ^ 2)⁻¹ * b τ p i := by
  have h0 := e_ne_zero τ
  refine Fin.cases ?_ (fun i => ?_) i
  · simp only [b, Fin.cons_zero]; rw [e_neg]; field_simp
  · simp only [b, inverseParam, Fin.cons_succ]; rw [e_sub, e_two, div_eq_inv_mul]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
