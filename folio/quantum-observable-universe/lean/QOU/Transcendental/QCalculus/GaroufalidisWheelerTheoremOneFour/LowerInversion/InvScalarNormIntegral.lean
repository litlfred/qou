/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerInversion.UpData

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `invScalar_normIntegral`

The continued cocycle of `S` on the lower half plane.

Archimedean step: T3 `invScalar_normIntegral`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst InLattice Resonant)

variable {n : ℕ}

theorem invScalar_normIntegral (z : ℂ) (p : Param n) (τ : ℂ) : invScalar z p τ = nodeWeight (b (-1 / τ) (τ⁻¹ • p)) 0 * normIntegral z p τ := by rw [invScalar, normIntegral]; ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
