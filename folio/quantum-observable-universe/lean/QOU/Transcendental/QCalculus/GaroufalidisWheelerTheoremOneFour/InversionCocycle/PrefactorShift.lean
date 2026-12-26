/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.InversionCocycle.WronskContInv

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `prefactor_shift`

The cocycle of `S` and its inverse as matrices of shifts of the scalar functions.

Archimedean step: T3 `prefactor_shift`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

/-- the cocycle of `S` -/
noncomputable def cocycleS (z : ℂ) (p : Param n) (τ : ℂ) : Module.End ℂ (Fin (n + 1) → ℂ) :=
  wronskCont (z / τ) (τ⁻¹ • p) (-1 / τ) * scale (fun j => (diagWeight τ j)⁻¹) * Ring.inverse (wronskCont z p τ)

/-- the inverse of the cocycle of `S` -/
noncomputable def cocycleSInv (z : ℂ) (p : Param n) (τ : ℂ) : Module.End ℂ (Fin (n + 1) → ℂ) :=
  wronskCont z p τ * scale (fun j => diagWeight τ j) * Ring.inverse (wronskCont (z / τ) (τ⁻¹ • p) (-1 / τ))

/-- the continued cocycle of `S` -/
noncomputable def contCocycleS (z : ℂ) (p : Param n) (τ : ℂ) : Module.End ℂ (Fin (n + 1) → ℂ) :=
  ofEntries (fun i l : Fin (n + 1) => cocycleScalar (z - (i : ℕ) - (l : ℕ) * τ) p τ) * Ring.inverse (ratMatrix z p τ)

/-- the continued inverse of the cocycle of `S` -/
noncomputable def contCocycleSInv (z : ℂ) (p : Param n) (τ : ℂ) : Module.End ℂ (Fin (n + 1) → ℂ) :=
  ofEntries (fun i l : Fin (n + 1) => invScalar (z + (l : ℕ) + (i : ℕ) * τ) p τ) * Ring.inverse (ratMatrix (z / τ) (τ⁻¹ • p) (-1 / τ))

theorem prefactor_shift {τ : ℂ} (h : 0 < τ.im) (j : Fin (n + 1)) (z : ℂ) (p : Param n) (m : ℤ) (k : ℕ) :
    prefactor j (z + m + k * τ) p τ = (e τ / b τ p j) ^ k * prefactor j z p τ := by rw [prefactor_add_nat h, prefactor_int]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
