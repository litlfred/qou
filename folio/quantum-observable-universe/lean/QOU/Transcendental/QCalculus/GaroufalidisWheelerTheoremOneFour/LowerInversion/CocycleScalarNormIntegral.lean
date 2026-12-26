/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerInversion.InvScalarNormIntegral

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `cocycleScalar_normIntegral`

The continued cocycle of `S` on the lower half plane.

Archimedean step: T3 `cocycleScalar_normIntegral`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst InLattice Resonant)

variable {n : ℕ}

theorem cocycleScalar_normIntegral (z : ℂ) (p : Param n) (τ : ℂ) : cocycleScalar z p τ = nodeWeight (b τ p) 0 * normIntegral (dualArg τ p z) (dualParam τ p) τ := by rw [cocycleScalar, normIntegral]; ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
