/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.LevelsAndLines
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerConstants.BconstMul

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `prod_ratio`

The solutions for `|q| > 1` are the dual series at `q⁻¹`.

Archimedean step: T3 `prod_ratio`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst InLattice Resonant phi)

open MathlibExt.QPochhammerTheta

variable {n : ℕ}

theorem prod_ratio (τ : ℂ) (p : Param n) : ∏ i, e (-τ) * a (inverseParam τ p) i / b (-τ) (inverseParam τ p) i = ∏ i, a p i / b τ p i :=
  Finset.prod_congr rfl fun i _ => by
    have := e_ne_zero τ; have := b_ne τ p i
    rw [a_inverseParam, b_inverseParam, e_neg]; field_simp

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
